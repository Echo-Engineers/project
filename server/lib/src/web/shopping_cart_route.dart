import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:shopping_cart_server/src/generated/protocol.dart';

class ShoppingCartRoute extends Route {
  ShoppingCartRoute()
    : super(
        methods: {
          Method.get,
          Method.post,
          Method.put,
          Method.delete,
          Method.options,
        },
      );

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final origin = _requestOrigin(request);
    if (origin != null && !_allowedOrigins.contains(origin)) {
      return Response.forbidden(
        body: Body.fromString(
          '{"error":"Origin is not allowed"}',
          mimeType: MimeType.json,
        ),
      );
    }

    final headers = _corsHeaders(origin);
    if (request.method == Method.options) {
      return Response.ok(body: Body.fromString(''), headers: headers);
    }

    try {
      await _ensureProducts(session);
      final path = request.url.path;

      if (request.method == Method.get && path == '/api/v1/products') {
        final products = await Product.db.find(
          session,
          orderBy: (t) => t.productCode,
        );
        return _jsonResponse(products.map(_productJson).toList(), headers);
      }

      final productMatch = RegExp(r'^/api/v1/products/([0-9]+)$')
          .firstMatch(path);
      if (request.method == Method.get && productMatch != null) {
        final product = await _findProduct(
          session,
          int.parse(productMatch.group(1)!),
        );
        if (product == null) {
          throw const _ApiException(404, 'Product not found');
        }
        return _jsonResponse(_productJson(product), headers);
      }

      if (request.method == Method.get && path == '/api/v1/cart') {
        final cartId = _requireCartId(request.queryParameters.raw['cartId']);
        return _jsonResponse(await _cartJson(session, cartId), headers);
      }

      if (request.method == Method.post && path == '/api/v1/cart/items') {
        final body = await _readBody(request);
        final cartId = _requireCartId(body['cartId']);
        final productCode = _requireInt(body['productId'], 'productId');
        if (await _findProduct(session, productCode) == null) {
          throw const _ApiException(404, 'Product not found');
        }

        final items = await _cartRows(session, cartId);
        if (!items.any((item) => item.productCode == productCode)) {
          await CartItem.db.insertRow(
            session,
            CartItem(cartId: cartId, productCode: productCode, quantity: 1),
          );
        }
        return _jsonResponse(await _cartJson(session, cartId), headers);
      }

      final cartItemMatch = RegExp(r'^/api/v1/cart/items/([0-9]+)$')
          .firstMatch(path);
      if (cartItemMatch != null && request.method == Method.put) {
        final body = await _readBody(request);
        final cartId = _requireCartId(body['cartId']);
        final productCode = int.parse(cartItemMatch.group(1)!);
        final quantity = _requireInt(body['quantity'], 'quantity');
        if (quantity < 1) {
          throw const _ApiException(400, 'Quantity must be at least one');
        }

        final item = await _findCartItem(session, cartId, productCode);
        if (item == null) {
          throw const _ApiException(404, 'Cart item not found');
        }
        await CartItem.db.updateRow(session, item.copyWith(quantity: quantity));
        return _jsonResponse(await _cartJson(session, cartId), headers);
      }

      if (cartItemMatch != null && request.method == Method.delete) {
        final cartId = _requireCartId(request.queryParameters.raw['cartId']);
        final productCode = int.parse(cartItemMatch.group(1)!);
        await CartItem.db.deleteWhere(
          session,
          where: (t) =>
              t.cartId.equals(cartId) & t.productCode.equals(productCode),
        );
        return _jsonResponse(await _cartJson(session, cartId), headers);
      }

      if (request.method == Method.get && path == '/api/v1/orders') {
        final cartId = _requireCartId(request.queryParameters.raw['cartId']);
        return _jsonResponse(await _ordersJson(session, cartId), headers);
      }

      if (request.method == Method.post && path == '/api/v1/orders') {
        final body = await _readBody(request);
        final cartId = _requireCartId(body['cartId']);
        final order = await _createOrder(session, cartId);
        return _jsonResponse(_orderJson(order), headers);
      }

      throw const _ApiException(404, 'Route not found');
    } on _ApiException catch (error) {
      return _errorResponse(error.statusCode, error.message, headers);
    } on FormatException {
      return _errorResponse(
        400,
        'Request body must contain valid JSON',
        headers,
      );
    }
  }

  Set<String> get _allowedOrigins {
    const developmentOrigins = {
      'http://localhost:3000',
      'http://127.0.0.1:3000',
    };
    final configured = Platform.environment['SHOPPING_CART_ALLOWED_ORIGINS'];
    if (configured == null || configured.trim().isEmpty) {
      return developmentOrigins;
    }
    return configured
        .split(',')
        .map((origin) => origin.trim())
        .where((origin) => origin.isNotEmpty)
        .toSet();
  }

  String? _requestOrigin(Request request) {
    final values = request.headers['origin'];
    if (values == null || values.isEmpty) {
      return null;
    }
    return values.first;
  }

  Headers _corsHeaders(String? origin) {
    return Headers.build((headers) {
      if (origin != null) {
        headers['Access-Control-Allow-Origin'] = [origin];
        headers['Vary'] = ['Origin'];
      }
      headers['Access-Control-Allow-Methods'] = [
        'GET, POST, PUT, DELETE, OPTIONS',
      ];
      headers['Access-Control-Allow-Headers'] = ['Content-Type'];
      headers['Access-Control-Max-Age'] = ['600'];
    });
  }

  Response _jsonResponse(Object data, Headers headers) {
    return Response.ok(
      body: Body.fromString(jsonEncode(data), mimeType: MimeType.json),
      headers: headers,
    );
  }

  Response _errorResponse(int statusCode, String message, Headers headers) {
    final body = Body.fromString(
      jsonEncode({'error': message}),
      mimeType: MimeType.json,
    );
    switch (statusCode) {
      case 400:
        return Response.badRequest(body: body, headers: headers);
      case 403:
        return Response.forbidden(body: body, headers: headers);
      default:
        return Response.notFound(body: body, headers: headers);
    }
  }

  Future<Map<String, dynamic>> _readBody(Request request) async {
    final decoded = jsonDecode(await request.readAsString());
    if (decoded is! Map<String, dynamic>) {
      throw const _ApiException(400, 'Request body must be a JSON object');
    }
    return decoded;
  }

  String _requireCartId(Object? value) {
    if (value is! String ||
        !RegExp(
          r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
        ).hasMatch(value)) {
      throw const _ApiException(400, 'A valid cartId is required');
    }
    return value;
  }

  int _requireInt(Object? value, String field) {
    if (value is! int) {
      throw _ApiException(400, '$field must be an integer');
    }
    return value;
  }

  Future<void> _ensureProducts(Session session) async {
    if (await Product.db.count(session) > 0) {
      return;
    }

    await Product.db.insert(session, [
      Product(
        productCode: 1,
        name: 'Machine 1',
        price: 2000,
        imageUrl: '/machines/1.png',
        description: 'A dependable machine for everyday work.',
      ),
      Product(
        productCode: 2,
        name: 'Machine 2',
        price: 4000,
        imageUrl: '/machines/2.png',
        description: 'A versatile machine built for regular use.',
      ),
      Product(
        productCode: 3,
        name: 'Machine 3',
        price: 5000,
        imageUrl: '/machines/3.png',
        description: 'A practical machine with a durable design.',
      ),
      Product(
        productCode: 4,
        name: 'Machine 4',
        price: 20000,
        imageUrl: '/machines/4.png',
        description: 'A high-capacity machine for demanding work.',
      ),
      Product(
        productCode: 5,
        name: 'Machine 5',
        price: 1000,
        imageUrl: '/machines/5.png',
        description: 'A compact machine for simple everyday tasks.',
      ),
      Product(
        productCode: 6,
        name: 'Machine 6',
        price: 2000,
        imageUrl: '/machines/6.png',
        description: 'A reliable machine with a straightforward design.',
      ),
    ], ignoreConflicts: true);
  }

  Future<Product?> _findProduct(Session session, int productCode) {
    return Product.db.findFirstRow(
      session,
      where: (t) => t.productCode.equals(productCode),
    );
  }

  Future<List<CartItem>> _cartRows(Session session, String cartId) {
    return CartItem.db.find(
      session,
      where: (t) => t.cartId.equals(cartId),
      orderBy: (t) => t.productCode,
    );
  }

  Future<CartItem?> _findCartItem(
    Session session,
    String cartId,
    int productCode,
  ) async {
    final items = await _cartRows(session, cartId);
    for (final item in items) {
      if (item.productCode == productCode) {
        return item;
      }
    }
    return null;
  }

  Future<Map<String, Object>> _cartJson(Session session, String cartId) async {
    final cartItems = await _cartRows(session, cartId);
    final products = await Product.db.find(session);
    final productsByCode = {
      for (final product in products) product.productCode: product,
    };
    var total = 0;
    final items = <Map<String, Object>>[];
    for (final cartItem in cartItems) {
      final product = productsByCode[cartItem.productCode];
      if (product == null) {
        throw StateError('Cart item references a missing product.');
      }
      total += product.price * cartItem.quantity;
      items.add({
        ..._productJson(product),
        'product_quantity': cartItem.quantity,
      });
    }
    return {'items': items, 'total': total};
  }

  Map<String, Object> _productJson(Product product) {
    return {
      'id': product.productCode,
      'product_name': product.name,
      'product_price': product.price,
      'product_image': product.imageUrl,
      'description': product.description,
    };
  }

  Future<_OrderReceipt> _createOrder(Session session, String cartId) {
    return session.db.transaction((transaction) async {
      final cartItems = await CartItem.db.find(
        session,
        where: (t) => t.cartId.equals(cartId),
        transaction: transaction,
      );
      if (cartItems.isEmpty) {
        throw const _ApiException(
          400,
          'Cannot place an order with an empty cart',
        );
      }

      final products = await Product.db.find(session, transaction: transaction);
      final productsByCode = {
        for (final product in products) product.productCode: product,
      };
      final orderLines = <_CartSnapshotLine>[];
      var total = 0;
      for (final cartItem in cartItems) {
        final product = productsByCode[cartItem.productCode];
        if (product == null) {
          throw StateError('Cart item references a missing product.');
        }
        total += product.price * cartItem.quantity;
        orderLines.add(
          _CartSnapshotLine(product: product, quantity: cartItem.quantity),
        );
      }

      final createdAt = DateTime.now().toUtc();
      final order = await ShopOrder.db.insertRow(
        session,
        ShopOrder(cartId: cartId, total: total, createdAt: createdAt),
        transaction: transaction,
      );
      final orderItems = orderLines
          .map(
            (line) => ShopOrderItem(
              orderId: order.id!,
              productCode: line.product.productCode,
              productName: line.product.name,
              unitPrice: line.product.price,
              quantity: line.quantity,
              imageUrl: line.product.imageUrl,
            ),
          )
          .toList();
      await ShopOrderItem.db.insert(
        session,
        orderItems,
        transaction: transaction,
      );
      await CartItem.db.delete(session, cartItems, transaction: transaction);

      return _OrderReceipt(order: order, items: orderItems, total: total);
    });
  }

  Map<String, Object> _orderJson(_OrderReceipt receipt) {
    return {
      'id': receipt.order.id!,
      'total': receipt.total,
      'createdAt': receipt.order.createdAt.toIso8601String(),
      'items': receipt.items.map((item) {
        return {
          'id': item.productCode,
          'product_name': item.productName,
          'product_price': item.unitPrice,
          'product_image': item.imageUrl,
          'product_quantity': item.quantity,
        };
      }).toList(),
    };
  }

  Future<List<Map<String, Object>>> _ordersJson(
    Session session,
    String cartId,
  ) async {
    final orders = await ShopOrder.db.find(
      session,
      where: (t) => t.cartId.equals(cartId),
      orderBy: (t) => t.createdAt,
    );
    final result = <Map<String, Object>>[];
    for (final order in orders.reversed) {
      final items = await ShopOrderItem.db.find(
        session,
        where: (t) => t.orderId.equals(order.id!),
        orderBy: (t) => t.productCode,
      );
      result.add(
        _orderJson(
          _OrderReceipt(order: order, items: items, total: order.total),
        ),
      );
    }
    return result;
  }
}

class _ApiException implements Exception {
  const _ApiException(this.statusCode, this.message);

  final int statusCode;
  final String message;
}

class _OrderReceipt {
  const _OrderReceipt({
    required this.order,
    required this.items,
    required this.total,
  });

  final ShopOrder order;
  final List<ShopOrderItem> items;
  final int total;
}

class _CartSnapshotLine {
  const _CartSnapshotLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;
}

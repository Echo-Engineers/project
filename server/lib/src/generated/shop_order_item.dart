/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:serverpod/serverpod.dart' as _is;

abstract class ShopOrderItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ShopOrderItem._({
    this.id,
    required this.orderId,
    required this.productCode,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
    required this.imageUrl,
  });

  factory ShopOrderItem({
    int? id,
    required int orderId,
    required int productCode,
    required String productName,
    required int unitPrice,
    required int quantity,
    required String imageUrl,
  }) = _ShopOrderItemImpl;

  factory ShopOrderItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShopOrderItem(
      id: jsonSerialization['id'] as int?,
      orderId: jsonSerialization['orderId'] as int,
      productCode: jsonSerialization['productCode'] as int,
      productName: jsonSerialization['productName'] as String,
      unitPrice: jsonSerialization['unitPrice'] as int,
      quantity: jsonSerialization['quantity'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  static final t = ShopOrderItemTable();

  static const db = ShopOrderItemRepository._();

  @override
  int? id;

  int orderId;

  int productCode;

  String productName;

  int unitPrice;

  int quantity;

  String imageUrl;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ShopOrderItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ShopOrderItem copyWith({
    int? id,
    int? orderId,
    int? productCode,
    String? productName,
    int? unitPrice,
    int? quantity,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShopOrderItem',
      if (id != null) 'id': id,
      'orderId': orderId,
      'productCode': productCode,
      'productName': productName,
      'unitPrice': unitPrice,
      'quantity': quantity,
      'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ShopOrderItemInclude include() {
    return ShopOrderItemInclude._();
  }

  static ShopOrderItemIncludeList includeList({
    _is.WhereExpressionBuilder<ShopOrderItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    ShopOrderItemInclude? include,
  }) {
    return ShopOrderItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShopOrderItemImpl extends ShopOrderItem {
  _ShopOrderItemImpl({
    int? id,
    required int orderId,
    required int productCode,
    required String productName,
    required int unitPrice,
    required int quantity,
    required String imageUrl,
  }) : super._(
         id: id,
         orderId: orderId,
         productCode: productCode,
         productName: productName,
         unitPrice: unitPrice,
         quantity: quantity,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [ShopOrderItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ShopOrderItem copyWith({
    Object? id = _Undefined,
    int? orderId,
    int? productCode,
    String? productName,
    int? unitPrice,
    int? quantity,
    String? imageUrl,
  }) {
    return ShopOrderItem(
      id: id is int? ? id : this.id,
      orderId: orderId ?? this.orderId,
      productCode: productCode ?? this.productCode,
      productName: productName ?? this.productName,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class ShopOrderItemUpdateTable extends _is.UpdateTable<ShopOrderItemTable> {
  ShopOrderItemUpdateTable(super.table);

  _is.ColumnValue<int, int> orderId(int value) =>
      _is.ColumnValue(table.orderId, value);

  _is.ColumnValue<int, int> productCode(int value) =>
      _is.ColumnValue(table.productCode, value);

  _is.ColumnValue<String, String> productName(String value) =>
      _is.ColumnValue(table.productName, value);

  _is.ColumnValue<int, int> unitPrice(int value) =>
      _is.ColumnValue(table.unitPrice, value);

  _is.ColumnValue<int, int> quantity(int value) =>
      _is.ColumnValue(table.quantity, value);

  _is.ColumnValue<String, String> imageUrl(String value) =>
      _is.ColumnValue(table.imageUrl, value);
}

class ShopOrderItemTable extends _is.Table<int?> {
  ShopOrderItemTable({super.tableRelation})
    : super(tableName: 'shop_order_item') {
    updateTable = ShopOrderItemUpdateTable(this);
    orderId = _is.ColumnInt('orderId', this);
    productCode = _is.ColumnInt('productCode', this);
    productName = _is.ColumnString('productName', this);
    unitPrice = _is.ColumnInt('unitPrice', this);
    quantity = _is.ColumnInt('quantity', this);
    imageUrl = _is.ColumnString('imageUrl', this);
  }

  late final ShopOrderItemUpdateTable updateTable;

  late final _is.ColumnInt orderId;

  late final _is.ColumnInt productCode;

  late final _is.ColumnString productName;

  late final _is.ColumnInt unitPrice;

  late final _is.ColumnInt quantity;

  late final _is.ColumnString imageUrl;

  @override
  List<_is.Column> get columns => [
    id,
    orderId,
    productCode,
    productName,
    unitPrice,
    quantity,
    imageUrl,
  ];
}

class ShopOrderItemInclude extends _is.IncludeObject {
  ShopOrderItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ShopOrderItem.t;
}

class ShopOrderItemIncludeList extends _is.IncludeList {
  ShopOrderItemIncludeList._({
    _is.WhereExpressionBuilder<ShopOrderItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ShopOrderItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ShopOrderItem.t;
}

class ShopOrderItemRepository {
  const ShopOrderItemRepository._();

  /// Returns a list of [ShopOrderItem]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ShopOrderItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ShopOrderItem>(
      where: where?.call(ShopOrderItem.t),
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ShopOrderItem]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ShopOrderItem.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ShopOrderItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ShopOrderItem>(
      where: where?.call(ShopOrderItem.t),
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ShopOrderItem] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ShopOrderItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderItemTable>? where,
    int? offset,
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ShopOrderItem>(
      where: where?.call(ShopOrderItem.t),
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ShopOrderItem] by its [id] or null if no such row exists.
  Future<ShopOrderItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ShopOrderItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ShopOrderItem]s in the list and returns the inserted rows.
  ///
  /// The returned [ShopOrderItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrderItem>> insert(
    _is.DatabaseSession session,
    List<ShopOrderItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ShopOrderItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ShopOrderItem] and returns the inserted row.
  ///
  /// The returned [ShopOrderItem] will have its `id` field set.
  Future<ShopOrderItem> insertRow(
    _is.DatabaseSession session,
    ShopOrderItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ShopOrderItem>(row, transaction: transaction);
  }

  /// Upserts all [ShopOrderItem]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ShopOrderItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrderItem>> upsert(
    _is.DatabaseSession session,
    List<ShopOrderItem> rows, {
    required _is.ColumnSelections<ShopOrderItemTable> conflictColumns,
    _is.ColumnSelections<ShopOrderItemTable>? updateColumns,
    _is.WhereExpressionBuilder<ShopOrderItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ShopOrderItem>(
      rows,
      conflictColumns: conflictColumns(ShopOrderItem.t),
      updateColumns: updateColumns?.call(ShopOrderItem.t),
      updateWhere: updateWhere?.call(ShopOrderItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ShopOrderItem] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ShopOrderItem] will have its `id` field set.
  Future<ShopOrderItem?> upsertRow(
    _is.DatabaseSession session,
    ShopOrderItem row, {
    required _is.ColumnSelections<ShopOrderItemTable> conflictColumns,
    _is.ColumnSelections<ShopOrderItemTable>? updateColumns,
    _is.WhereExpressionBuilder<ShopOrderItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ShopOrderItem>(
      row,
      conflictColumns: conflictColumns(ShopOrderItem.t),
      updateColumns: updateColumns?.call(ShopOrderItem.t),
      updateWhere: updateWhere?.call(ShopOrderItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [ShopOrderItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrderItem>> update(
    _is.DatabaseSession session,
    List<ShopOrderItem> rows, {
    _is.ColumnSelections<ShopOrderItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ShopOrderItem>(
      rows,
      columns: columns?.call(ShopOrderItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ShopOrderItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ShopOrderItem> updateRow(
    _is.DatabaseSession session,
    ShopOrderItem row, {
    _is.ColumnSelections<ShopOrderItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ShopOrderItem>(
      row,
      columns: columns?.call(ShopOrderItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ShopOrderItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ShopOrderItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ShopOrderItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ShopOrderItem>(
      id,
      columnValues: columnValues(ShopOrderItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ShopOrderItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrderItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ShopOrderItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ShopOrderItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ShopOrderItem>(
      columnValues: columnValues(ShopOrderItem.t.updateTable),
      where: where(ShopOrderItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ShopOrderItem]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrderItem>> delete(
    _is.DatabaseSession session,
    List<ShopOrderItem> rows, {
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ShopOrderItem>(
      rows,
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ShopOrderItem].
  Future<ShopOrderItem> deleteRow(
    _is.DatabaseSession session,
    ShopOrderItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ShopOrderItem>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrderItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShopOrderItemTable> where,
    _is.OrderByBuilder<ShopOrderItemTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ShopOrderItem>(
      where: where(ShopOrderItem.t),
      orderBy: orderBy?.call(ShopOrderItem.t),
      orderByList: orderByList?.call(ShopOrderItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ShopOrderItem>(
      where: where?.call(ShopOrderItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ShopOrderItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShopOrderItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ShopOrderItem>(
      where: where(ShopOrderItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

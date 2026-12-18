/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:serverpod/serverpod.dart' as _is;
import 'package:shopping_cart_server/src/generated/protocol.dart' as _irpfbxl1;

import 'shop_order_item.dart' as _iny46mfz;

abstract class ShopOrder
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ShopOrder._({
    this.id,
    required this.cartId,
    required this.total,
    required this.createdAt,
    this.items,
  });

  factory ShopOrder({
    int? id,
    required String cartId,
    required int total,
    required DateTime createdAt,
    List<_iny46mfz.ShopOrderItem>? items,
  }) = _ShopOrderImpl;

  factory ShopOrder.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShopOrder(
      id: jsonSerialization['id'] as int?,
      cartId: jsonSerialization['cartId'] as String,
      total: jsonSerialization['total'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      items: jsonSerialization['items'] == null
          ? null
          : _irpfbxl1.Protocol().deserialize<List<_iny46mfz.ShopOrderItem>>(
              jsonSerialization['items'],
            ),
    );
  }

  static final t = ShopOrderTable();

  static const db = ShopOrderRepository._();

  @override
  int? id;

  String cartId;

  int total;

  DateTime createdAt;

  List<_iny46mfz.ShopOrderItem>? items;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ShopOrder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ShopOrder copyWith({
    int? id,
    String? cartId,
    int? total,
    DateTime? createdAt,
    List<_iny46mfz.ShopOrderItem>? items =
        const _is.$UndefinedList<_iny46mfz.ShopOrderItem>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShopOrder',
      if (id != null) 'id': id,
      'cartId': cartId,
      'total': total,
      'createdAt': createdAt.toJson(),
      if (items != null) 'items': items?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ShopOrderInclude include({_iny46mfz.ShopOrderItemIncludeList? items}) {
    return ShopOrderInclude._(items: items);
  }

  static ShopOrderIncludeList includeList({
    _is.WhereExpressionBuilder<ShopOrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    ShopOrderInclude? include,
  }) {
    return ShopOrderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShopOrderImpl extends ShopOrder {
  _ShopOrderImpl({
    int? id,
    required String cartId,
    required int total,
    required DateTime createdAt,
    List<_iny46mfz.ShopOrderItem>? items,
  }) : super._(
         id: id,
         cartId: cartId,
         total: total,
         createdAt: createdAt,
         items: items,
       );

  /// Returns a shallow copy of this [ShopOrder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ShopOrder copyWith({
    Object? id = _Undefined,
    String? cartId,
    int? total,
    DateTime? createdAt,
    List<_iny46mfz.ShopOrderItem>? items =
        const _is.$UndefinedList<_iny46mfz.ShopOrderItem>(),
  }) {
    return ShopOrder(
      id: id is int? ? id : this.id,
      cartId: cartId ?? this.cartId,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
      items: items is _is.UndefinedSentinel
          ? this.items?.map((e0) => e0.copyWith()).toList()
          : items,
    );
  }
}

class ShopOrderUpdateTable extends _is.UpdateTable<ShopOrderTable> {
  ShopOrderUpdateTable(super.table);

  _is.ColumnValue<String, String> cartId(String value) =>
      _is.ColumnValue(table.cartId, value);

  _is.ColumnValue<int, int> total(int value) =>
      _is.ColumnValue(table.total, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);
}

class ShopOrderTable extends _is.Table<int?> {
  ShopOrderTable({super.tableRelation}) : super(tableName: 'shop_order') {
    updateTable = ShopOrderUpdateTable(this);
    cartId = _is.ColumnString('cartId', this);
    total = _is.ColumnInt('total', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
  }

  late final ShopOrderUpdateTable updateTable;

  late final _is.ColumnString cartId;

  late final _is.ColumnInt total;

  late final _is.ColumnDateTime createdAt;

  _iny46mfz.ShopOrderItemTable? ___items;

  _is.ManyRelation<_iny46mfz.ShopOrderItemTable>? _items;

  _iny46mfz.ShopOrderItemTable get __items {
    if (___items != null) return ___items!;
    ___items = _is.createRelationTable(
      relationFieldName: '__items',
      field: ShopOrder.t.id,
      foreignField: _iny46mfz.ShopOrderItem.t.orderId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iny46mfz.ShopOrderItemTable(tableRelation: foreignTableRelation),
    );
    return ___items!;
  }

  _is.ManyRelation<_iny46mfz.ShopOrderItemTable> get items {
    if (_items != null) return _items!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'items',
      field: ShopOrder.t.id,
      foreignField: _iny46mfz.ShopOrderItem.t.orderId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iny46mfz.ShopOrderItemTable(tableRelation: foreignTableRelation),
    );
    _items = _is.ManyRelation<_iny46mfz.ShopOrderItemTable>(
      tableWithRelations: relationTable,
      table: _iny46mfz.ShopOrderItemTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _items!;
  }

  @override
  List<_is.Column> get columns => [id, cartId, total, createdAt];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'items') {
      return __items;
    }
    return null;
  }
}

class ShopOrderInclude extends _is.IncludeObject {
  ShopOrderInclude._({_iny46mfz.ShopOrderItemIncludeList? items}) {
    _items = items;
  }

  _iny46mfz.ShopOrderItemIncludeList? _items;

  @override
  Map<String, _is.Include?> get includes => {'items': _items};

  @override
  _is.Table<int?> get table => ShopOrder.t;
}

class ShopOrderIncludeList extends _is.IncludeList {
  ShopOrderIncludeList._({
    _is.WhereExpressionBuilder<ShopOrderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ShopOrder.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ShopOrder.t;
}

class ShopOrderRepository {
  const ShopOrderRepository._();

  final attach = const ShopOrderAttachRepository._();

  final attachRow = const ShopOrderAttachRowRepository._();

  /// Returns a list of [ShopOrder]s matching the given query parameters.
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
  Future<List<ShopOrder>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    _is.Transaction? transaction,
    ShopOrderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ShopOrder>(
      where: where?.call(ShopOrder.t),
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ShopOrder]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ShopOrder.t`.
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
  _ida.Stream<List<ShopOrder>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    ShopOrderInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ShopOrder>(
      where: where?.call(ShopOrder.t),
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ShopOrder] matching the given query parameters.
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
  Future<ShopOrder?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderTable>? where,
    int? offset,
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    _is.Transaction? transaction,
    ShopOrderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ShopOrder>(
      where: where?.call(ShopOrder.t),
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ShopOrder] by its [id] or null if no such row exists.
  Future<ShopOrder?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ShopOrderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ShopOrder>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ShopOrder]s in the list and returns the inserted rows.
  ///
  /// The returned [ShopOrder]s will have their `id` fields set.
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
  Future<List<ShopOrder>> insert(
    _is.DatabaseSession session,
    List<ShopOrder> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ShopOrder>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ShopOrder] and returns the inserted row.
  ///
  /// The returned [ShopOrder] will have its `id` field set.
  Future<ShopOrder> insertRow(
    _is.DatabaseSession session,
    ShopOrder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ShopOrder>(row, transaction: transaction);
  }

  /// Upserts all [ShopOrder]s in the list and returns the resulting rows.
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
  /// The returned [ShopOrder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrder>> upsert(
    _is.DatabaseSession session,
    List<ShopOrder> rows, {
    required _is.ColumnSelections<ShopOrderTable> conflictColumns,
    _is.ColumnSelections<ShopOrderTable>? updateColumns,
    _is.WhereExpressionBuilder<ShopOrderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ShopOrder>(
      rows,
      conflictColumns: conflictColumns(ShopOrder.t),
      updateColumns: updateColumns?.call(ShopOrder.t),
      updateWhere: updateWhere?.call(ShopOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ShopOrder] and returns the resulting row.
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
  /// The returned [ShopOrder] will have its `id` field set.
  Future<ShopOrder?> upsertRow(
    _is.DatabaseSession session,
    ShopOrder row, {
    required _is.ColumnSelections<ShopOrderTable> conflictColumns,
    _is.ColumnSelections<ShopOrderTable>? updateColumns,
    _is.WhereExpressionBuilder<ShopOrderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ShopOrder>(
      row,
      conflictColumns: conflictColumns(ShopOrder.t),
      updateColumns: updateColumns?.call(ShopOrder.t),
      updateWhere: updateWhere?.call(ShopOrder.t),
      transaction: transaction,
    );
  }

  /// Updates all [ShopOrder]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrder>> update(
    _is.DatabaseSession session,
    List<ShopOrder> rows, {
    _is.ColumnSelections<ShopOrderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ShopOrder>(
      rows,
      columns: columns?.call(ShopOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ShopOrder]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ShopOrder> updateRow(
    _is.DatabaseSession session,
    ShopOrder row, {
    _is.ColumnSelections<ShopOrderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ShopOrder>(
      row,
      columns: columns?.call(ShopOrder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ShopOrder] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ShopOrder?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ShopOrderUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ShopOrder>(
      id,
      columnValues: columnValues(ShopOrder.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ShopOrder]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrder>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ShopOrderUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ShopOrderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ShopOrder>(
      columnValues: columnValues(ShopOrder.t.updateTable),
      where: where(ShopOrder.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ShopOrder]s in the list and returns the deleted rows.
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
  Future<List<ShopOrder>> delete(
    _is.DatabaseSession session,
    List<ShopOrder> rows, {
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ShopOrder>(
      rows,
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ShopOrder].
  Future<ShopOrder> deleteRow(
    _is.DatabaseSession session,
    ShopOrder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ShopOrder>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShopOrder>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShopOrderTable> where,
    _is.OrderByBuilder<ShopOrderTable>? orderBy,
    _is.OrderByListBuilder<ShopOrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ShopOrder>(
      where: where(ShopOrder.t),
      orderBy: orderBy?.call(ShopOrder.t),
      orderByList: orderByList?.call(ShopOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShopOrderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ShopOrder>(
      where: where?.call(ShopOrder.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ShopOrder] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShopOrderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ShopOrder>(
      where: where(ShopOrder.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ShopOrderAttachRepository {
  const ShopOrderAttachRepository._();

  /// Creates a relation between this [ShopOrder] and the given [ShopOrderItem]s
  /// by setting each [ShopOrderItem]'s foreign key `orderId` to refer to this [ShopOrder].
  Future<void> items(
    _is.DatabaseSession session,
    ShopOrder shopOrder,
    List<_iny46mfz.ShopOrderItem> shopOrderItem, {
    _is.Transaction? transaction,
  }) async {
    if (shopOrderItem.any((e) => e.id == null)) {
      throw ArgumentError.notNull('shopOrderItem.id');
    }
    if (shopOrder.id == null) {
      throw ArgumentError.notNull('shopOrder.id');
    }

    var $shopOrderItem = shopOrderItem
        .map((e) => e.copyWith(orderId: shopOrder.id))
        .toList();
    await session.db.update<_iny46mfz.ShopOrderItem>(
      $shopOrderItem,
      columns: [_iny46mfz.ShopOrderItem.t.orderId],
      transaction: transaction,
    );
  }
}

class ShopOrderAttachRowRepository {
  const ShopOrderAttachRowRepository._();

  /// Creates a relation between this [ShopOrder] and the given [ShopOrderItem]
  /// by setting the [ShopOrderItem]'s foreign key `orderId` to refer to this [ShopOrder].
  Future<void> items(
    _is.DatabaseSession session,
    ShopOrder shopOrder,
    _iny46mfz.ShopOrderItem shopOrderItem, {
    _is.Transaction? transaction,
  }) async {
    if (shopOrderItem.id == null) {
      throw ArgumentError.notNull('shopOrderItem.id');
    }
    if (shopOrder.id == null) {
      throw ArgumentError.notNull('shopOrder.id');
    }

    var $shopOrderItem = shopOrderItem.copyWith(orderId: shopOrder.id);
    await session.db.updateRow<_iny46mfz.ShopOrderItem>(
      $shopOrderItem,
      columns: [_iny46mfz.ShopOrderItem.t.orderId],
      transaction: transaction,
    );
  }
}

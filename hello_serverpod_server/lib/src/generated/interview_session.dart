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

abstract class InterviewSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  InterviewSession._({
    this.id,
    required this.userInfoId,
    required this.roleTitle,
    required this.difficulty,
    required this.overallScore,
    required this.createdAt,
  });

  factory InterviewSession({
    int? id,
    required int userInfoId,
    required String roleTitle,
    required String difficulty,
    required int overallScore,
    required DateTime createdAt,
  }) = _InterviewSessionImpl;

  factory InterviewSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewSession(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      roleTitle: jsonSerialization['roleTitle'] as String,
      difficulty: jsonSerialization['difficulty'] as String,
      overallScore: jsonSerialization['overallScore'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = InterviewSessionTable();

  static const db = InterviewSessionRepository._();

  @override
  int? id;

  int userInfoId;

  String roleTitle;

  String difficulty;

  int overallScore;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InterviewSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InterviewSession copyWith({
    int? id,
    int? userInfoId,
    String? roleTitle,
    String? difficulty,
    int? overallScore,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewSession',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'roleTitle': roleTitle,
      'difficulty': difficulty,
      'overallScore': overallScore,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewSession',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'roleTitle': roleTitle,
      'difficulty': difficulty,
      'overallScore': overallScore,
      'createdAt': createdAt.toJson(),
    };
  }

  static InterviewSessionInclude include() {
    return InterviewSessionInclude._();
  }

  static InterviewSessionIncludeList includeList({
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    InterviewSessionInclude? include,
  }) {
    return InterviewSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InterviewSessionImpl extends InterviewSession {
  _InterviewSessionImpl({
    int? id,
    required int userInfoId,
    required String roleTitle,
    required String difficulty,
    required int overallScore,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userInfoId: userInfoId,
         roleTitle: roleTitle,
         difficulty: difficulty,
         overallScore: overallScore,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InterviewSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InterviewSession copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    String? roleTitle,
    String? difficulty,
    int? overallScore,
    DateTime? createdAt,
  }) {
    return InterviewSession(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      roleTitle: roleTitle ?? this.roleTitle,
      difficulty: difficulty ?? this.difficulty,
      overallScore: overallScore ?? this.overallScore,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class InterviewSessionUpdateTable
    extends _is.UpdateTable<InterviewSessionTable> {
  InterviewSessionUpdateTable(super.table);

  _is.ColumnValue<int, int> userInfoId(int value) => _is.ColumnValue(
    table.userInfoId,
    value,
  );

  _is.ColumnValue<String, String> roleTitle(String value) => _is.ColumnValue(
    table.roleTitle,
    value,
  );

  _is.ColumnValue<String, String> difficulty(String value) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<int, int> overallScore(int value) => _is.ColumnValue(
    table.overallScore,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class InterviewSessionTable extends _is.Table<int?> {
  InterviewSessionTable({super.tableRelation})
    : super(tableName: 'interview_session') {
    updateTable = InterviewSessionUpdateTable(this);
    userInfoId = _is.ColumnInt(
      'userInfoId',
      this,
    );
    roleTitle = _is.ColumnString(
      'roleTitle',
      this,
    );
    difficulty = _is.ColumnString(
      'difficulty',
      this,
    );
    overallScore = _is.ColumnInt(
      'overallScore',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final InterviewSessionUpdateTable updateTable;

  late final _is.ColumnInt userInfoId;

  late final _is.ColumnString roleTitle;

  late final _is.ColumnString difficulty;

  late final _is.ColumnInt overallScore;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userInfoId,
    roleTitle,
    difficulty,
    overallScore,
    createdAt,
  ];
}

class InterviewSessionInclude extends _is.IncludeObject {
  InterviewSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => InterviewSession.t;
}

class InterviewSessionIncludeList extends _is.IncludeList {
  InterviewSessionIncludeList._({
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InterviewSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InterviewSession.t;
}

class InterviewSessionRepository {
  const InterviewSessionRepository._();

  /// Returns a list of [InterviewSession]s matching the given query parameters.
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
  Future<List<InterviewSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InterviewSession>(
      where: where?.call(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InterviewSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InterviewSession.t`.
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
  _ida.Stream<List<InterviewSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InterviewSession>(
      where: where?.call(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InterviewSession] matching the given query parameters.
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
  Future<InterviewSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InterviewSession>(
      where: where?.call(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InterviewSession] by its [id] or null if no such row exists.
  Future<InterviewSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InterviewSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InterviewSession]s in the list and returns the inserted rows.
  ///
  /// The returned [InterviewSession]s will have their `id` fields set.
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
  Future<List<InterviewSession>> insert(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InterviewSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InterviewSession] and returns the inserted row.
  ///
  /// The returned [InterviewSession] will have its `id` field set.
  Future<InterviewSession> insertRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InterviewSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InterviewSession]s in the list and returns the resulting rows.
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
  /// The returned [InterviewSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> upsert(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    required _is.ColumnSelections<InterviewSessionTable> conflictColumns,
    _is.ColumnSelections<InterviewSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InterviewSession>(
      rows,
      conflictColumns: conflictColumns(InterviewSession.t),
      updateColumns: updateColumns?.call(InterviewSession.t),
      updateWhere: updateWhere?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InterviewSession] and returns the resulting row.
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
  /// The returned [InterviewSession] will have its `id` field set.
  Future<InterviewSession?> upsertRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    required _is.ColumnSelections<InterviewSessionTable> conflictColumns,
    _is.ColumnSelections<InterviewSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InterviewSession>(
      row,
      conflictColumns: conflictColumns(InterviewSession.t),
      updateColumns: updateColumns?.call(InterviewSession.t),
      updateWhere: updateWhere?.call(InterviewSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> update(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    _is.ColumnSelections<InterviewSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InterviewSession>(
      rows,
      columns: columns?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InterviewSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InterviewSession> updateRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    _is.ColumnSelections<InterviewSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InterviewSession>(
      row,
      columns: columns?.call(InterviewSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InterviewSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InterviewSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InterviewSessionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InterviewSession>(
      id,
      columnValues: columnValues(InterviewSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InterviewSessionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InterviewSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InterviewSession>(
      columnValues: columnValues(InterviewSession.t.updateTable),
      where: where(InterviewSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InterviewSession]s in the list and returns the deleted rows.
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
  Future<List<InterviewSession>> delete(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InterviewSession>(
      rows,
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InterviewSession].
  Future<InterviewSession> deleteRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InterviewSession>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewSessionTable> where,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InterviewSession>(
      where: where(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InterviewSession>(
      where: where?.call(InterviewSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InterviewSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InterviewSession>(
      where: where(InterviewSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

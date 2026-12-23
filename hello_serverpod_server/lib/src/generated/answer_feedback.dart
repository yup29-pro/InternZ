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

abstract class AnswerFeedback
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AnswerFeedback._({
    this.id,
    required this.sessionId,
    required this.question,
    required this.transcript,
    required this.score,
    required this.strengths,
    required this.improve,
    required this.betterAnswer,
  });

  factory AnswerFeedback({
    int? id,
    required int sessionId,
    required String question,
    required String transcript,
    required int score,
    required String strengths,
    required String improve,
    required String betterAnswer,
  }) = _AnswerFeedbackImpl;

  factory AnswerFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnswerFeedback(
      id: jsonSerialization['id'] as int?,
      sessionId: jsonSerialization['sessionId'] as int,
      question: jsonSerialization['question'] as String,
      transcript: jsonSerialization['transcript'] as String,
      score: jsonSerialization['score'] as int,
      strengths: jsonSerialization['strengths'] as String,
      improve: jsonSerialization['improve'] as String,
      betterAnswer: jsonSerialization['betterAnswer'] as String,
    );
  }

  static final t = AnswerFeedbackTable();

  static const db = AnswerFeedbackRepository._();

  @override
  int? id;

  int sessionId;

  String question;

  String transcript;

  int score;

  String strengths;

  String improve;

  String betterAnswer;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AnswerFeedback copyWith({
    int? id,
    int? sessionId,
    String? question,
    String? transcript,
    int? score,
    String? strengths,
    String? improve,
    String? betterAnswer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnswerFeedback',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'question': question,
      'transcript': transcript,
      'score': score,
      'strengths': strengths,
      'improve': improve,
      'betterAnswer': betterAnswer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnswerFeedback',
      if (id != null) 'id': id,
      'sessionId': sessionId,
      'question': question,
      'transcript': transcript,
      'score': score,
      'strengths': strengths,
      'improve': improve,
      'betterAnswer': betterAnswer,
    };
  }

  static AnswerFeedbackInclude include() {
    return AnswerFeedbackInclude._();
  }

  static AnswerFeedbackIncludeList includeList({
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    AnswerFeedbackInclude? include,
  }) {
    return AnswerFeedbackIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AnswerFeedbackImpl extends AnswerFeedback {
  _AnswerFeedbackImpl({
    int? id,
    required int sessionId,
    required String question,
    required String transcript,
    required int score,
    required String strengths,
    required String improve,
    required String betterAnswer,
  }) : super._(
         id: id,
         sessionId: sessionId,
         question: question,
         transcript: transcript,
         score: score,
         strengths: strengths,
         improve: improve,
         betterAnswer: betterAnswer,
       );

  /// Returns a shallow copy of this [AnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AnswerFeedback copyWith({
    Object? id = _Undefined,
    int? sessionId,
    String? question,
    String? transcript,
    int? score,
    String? strengths,
    String? improve,
    String? betterAnswer,
  }) {
    return AnswerFeedback(
      id: id is int? ? id : this.id,
      sessionId: sessionId ?? this.sessionId,
      question: question ?? this.question,
      transcript: transcript ?? this.transcript,
      score: score ?? this.score,
      strengths: strengths ?? this.strengths,
      improve: improve ?? this.improve,
      betterAnswer: betterAnswer ?? this.betterAnswer,
    );
  }
}

class AnswerFeedbackUpdateTable extends _is.UpdateTable<AnswerFeedbackTable> {
  AnswerFeedbackUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionId(int value) => _is.ColumnValue(
    table.sessionId,
    value,
  );

  _is.ColumnValue<String, String> question(String value) => _is.ColumnValue(
    table.question,
    value,
  );

  _is.ColumnValue<String, String> transcript(String value) => _is.ColumnValue(
    table.transcript,
    value,
  );

  _is.ColumnValue<int, int> score(int value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<String, String> strengths(String value) => _is.ColumnValue(
    table.strengths,
    value,
  );

  _is.ColumnValue<String, String> improve(String value) => _is.ColumnValue(
    table.improve,
    value,
  );

  _is.ColumnValue<String, String> betterAnswer(String value) => _is.ColumnValue(
    table.betterAnswer,
    value,
  );
}

class AnswerFeedbackTable extends _is.Table<int?> {
  AnswerFeedbackTable({super.tableRelation})
    : super(tableName: 'answer_feedback') {
    updateTable = AnswerFeedbackUpdateTable(this);
    sessionId = _is.ColumnInt(
      'sessionId',
      this,
    );
    question = _is.ColumnString(
      'question',
      this,
    );
    transcript = _is.ColumnString(
      'transcript',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
    strengths = _is.ColumnString(
      'strengths',
      this,
    );
    improve = _is.ColumnString(
      'improve',
      this,
    );
    betterAnswer = _is.ColumnString(
      'betterAnswer',
      this,
    );
  }

  late final AnswerFeedbackUpdateTable updateTable;

  late final _is.ColumnInt sessionId;

  late final _is.ColumnString question;

  late final _is.ColumnString transcript;

  late final _is.ColumnInt score;

  late final _is.ColumnString strengths;

  late final _is.ColumnString improve;

  late final _is.ColumnString betterAnswer;

  @override
  List<_is.Column> get columns => [
    id,
    sessionId,
    question,
    transcript,
    score,
    strengths,
    improve,
    betterAnswer,
  ];
}

class AnswerFeedbackInclude extends _is.IncludeObject {
  AnswerFeedbackInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AnswerFeedback.t;
}

class AnswerFeedbackIncludeList extends _is.IncludeList {
  AnswerFeedbackIncludeList._({
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AnswerFeedback.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AnswerFeedback.t;
}

class AnswerFeedbackRepository {
  const AnswerFeedbackRepository._();

  /// Returns a list of [AnswerFeedback]s matching the given query parameters.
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
  Future<List<AnswerFeedback>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AnswerFeedback>(
      where: where?.call(AnswerFeedback.t),
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AnswerFeedback]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AnswerFeedback.t`.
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
  _ida.Stream<List<AnswerFeedback>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AnswerFeedback>(
      where: where?.call(AnswerFeedback.t),
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AnswerFeedback] matching the given query parameters.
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
  Future<AnswerFeedback?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? where,
    int? offset,
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AnswerFeedback>(
      where: where?.call(AnswerFeedback.t),
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AnswerFeedback] by its [id] or null if no such row exists.
  Future<AnswerFeedback?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AnswerFeedback>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AnswerFeedback]s in the list and returns the inserted rows.
  ///
  /// The returned [AnswerFeedback]s will have their `id` fields set.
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
  Future<List<AnswerFeedback>> insert(
    _is.DatabaseSession session,
    List<AnswerFeedback> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AnswerFeedback>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AnswerFeedback] and returns the inserted row.
  ///
  /// The returned [AnswerFeedback] will have its `id` field set.
  Future<AnswerFeedback> insertRow(
    _is.DatabaseSession session,
    AnswerFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AnswerFeedback>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AnswerFeedback]s in the list and returns the resulting rows.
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
  /// The returned [AnswerFeedback]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerFeedback>> upsert(
    _is.DatabaseSession session,
    List<AnswerFeedback> rows, {
    required _is.ColumnSelections<AnswerFeedbackTable> conflictColumns,
    _is.ColumnSelections<AnswerFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AnswerFeedback>(
      rows,
      conflictColumns: conflictColumns(AnswerFeedback.t),
      updateColumns: updateColumns?.call(AnswerFeedback.t),
      updateWhere: updateWhere?.call(AnswerFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AnswerFeedback] and returns the resulting row.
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
  /// The returned [AnswerFeedback] will have its `id` field set.
  Future<AnswerFeedback?> upsertRow(
    _is.DatabaseSession session,
    AnswerFeedback row, {
    required _is.ColumnSelections<AnswerFeedbackTable> conflictColumns,
    _is.ColumnSelections<AnswerFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AnswerFeedback>(
      row,
      conflictColumns: conflictColumns(AnswerFeedback.t),
      updateColumns: updateColumns?.call(AnswerFeedback.t),
      updateWhere: updateWhere?.call(AnswerFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates all [AnswerFeedback]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerFeedback>> update(
    _is.DatabaseSession session,
    List<AnswerFeedback> rows, {
    _is.ColumnSelections<AnswerFeedbackTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AnswerFeedback>(
      rows,
      columns: columns?.call(AnswerFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AnswerFeedback]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AnswerFeedback> updateRow(
    _is.DatabaseSession session,
    AnswerFeedback row, {
    _is.ColumnSelections<AnswerFeedbackTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AnswerFeedback>(
      row,
      columns: columns?.call(AnswerFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AnswerFeedback] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AnswerFeedback?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AnswerFeedbackUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AnswerFeedback>(
      id,
      columnValues: columnValues(AnswerFeedback.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AnswerFeedback]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerFeedback>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AnswerFeedbackUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AnswerFeedbackTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AnswerFeedback>(
      columnValues: columnValues(AnswerFeedback.t.updateTable),
      where: where(AnswerFeedback.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AnswerFeedback]s in the list and returns the deleted rows.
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
  Future<List<AnswerFeedback>> delete(
    _is.DatabaseSession session,
    List<AnswerFeedback> rows, {
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AnswerFeedback>(
      rows,
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AnswerFeedback].
  Future<AnswerFeedback> deleteRow(
    _is.DatabaseSession session,
    AnswerFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AnswerFeedback>(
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
  Future<List<AnswerFeedback>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnswerFeedbackTable> where,
    _is.OrderByBuilder<AnswerFeedbackTable>? orderBy,
    _is.OrderByListBuilder<AnswerFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AnswerFeedback>(
      where: where(AnswerFeedback.t),
      orderBy: orderBy?.call(AnswerFeedback.t),
      orderByList: orderByList?.call(AnswerFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerFeedbackTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AnswerFeedback>(
      where: where?.call(AnswerFeedback.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AnswerFeedback] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnswerFeedbackTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AnswerFeedback>(
      where: where(AnswerFeedback.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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
import 'package:hello_serverpod_server/src/generated/protocol.dart'
    as _ihk6okpt;
import 'package:serverpod/serverpod.dart' as _is;

abstract class Job implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Job._({
    this.id,
    required this.externalId,
    required this.role,
    required this.company,
    required this.location,
    required this.workMode,
    required this.stipend,
    required this.duration,
    required this.description,
    required this.requiredSkills,
    required this.postedAgo,
    this.applyUrl,
    required this.fetchedAt,
  });

  factory Job({
    int? id,
    required String externalId,
    required String role,
    required String company,
    required String location,
    required String workMode,
    required String stipend,
    required String duration,
    required String description,
    required List<String> requiredSkills,
    required String postedAgo,
    String? applyUrl,
    required DateTime fetchedAt,
  }) = _JobImpl;

  factory Job.fromJson(Map<String, dynamic> jsonSerialization) {
    return Job(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      role: jsonSerialization['role'] as String,
      company: jsonSerialization['company'] as String,
      location: jsonSerialization['location'] as String,
      workMode: jsonSerialization['workMode'] as String,
      stipend: jsonSerialization['stipend'] as String,
      duration: jsonSerialization['duration'] as String,
      description: jsonSerialization['description'] as String,
      requiredSkills: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      postedAgo: jsonSerialization['postedAgo'] as String,
      applyUrl: jsonSerialization['applyUrl'] as String?,
      fetchedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['fetchedAt'],
      ),
    );
  }

  static final t = JobTable();

  static const db = JobRepository._();

  @override
  int? id;

  String externalId;

  String role;

  String company;

  String location;

  String workMode;

  String stipend;

  String duration;

  String description;

  List<String> requiredSkills;

  String postedAgo;

  String? applyUrl;

  DateTime fetchedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Job]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Job copyWith({
    int? id,
    String? externalId,
    String? role,
    String? company,
    String? location,
    String? workMode,
    String? stipend,
    String? duration,
    String? description,
    List<String>? requiredSkills,
    String? postedAgo,
    String? applyUrl,
    DateTime? fetchedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Job',
      if (id != null) 'id': id,
      'externalId': externalId,
      'role': role,
      'company': company,
      'location': location,
      'workMode': workMode,
      'stipend': stipend,
      'duration': duration,
      'description': description,
      'requiredSkills': requiredSkills.toJson(),
      'postedAgo': postedAgo,
      if (applyUrl != null) 'applyUrl': applyUrl,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Job',
      if (id != null) 'id': id,
      'externalId': externalId,
      'role': role,
      'company': company,
      'location': location,
      'workMode': workMode,
      'stipend': stipend,
      'duration': duration,
      'description': description,
      'requiredSkills': requiredSkills.toJson(),
      'postedAgo': postedAgo,
      if (applyUrl != null) 'applyUrl': applyUrl,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  static JobInclude include() {
    return JobInclude._();
  }

  static JobIncludeList includeList({
    _is.WhereExpressionBuilder<JobTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    JobInclude? include,
  }) {
    return JobIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobImpl extends Job {
  _JobImpl({
    int? id,
    required String externalId,
    required String role,
    required String company,
    required String location,
    required String workMode,
    required String stipend,
    required String duration,
    required String description,
    required List<String> requiredSkills,
    required String postedAgo,
    String? applyUrl,
    required DateTime fetchedAt,
  }) : super._(
         id: id,
         externalId: externalId,
         role: role,
         company: company,
         location: location,
         workMode: workMode,
         stipend: stipend,
         duration: duration,
         description: description,
         requiredSkills: requiredSkills,
         postedAgo: postedAgo,
         applyUrl: applyUrl,
         fetchedAt: fetchedAt,
       );

  /// Returns a shallow copy of this [Job]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Job copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? role,
    String? company,
    String? location,
    String? workMode,
    String? stipend,
    String? duration,
    String? description,
    List<String>? requiredSkills,
    String? postedAgo,
    Object? applyUrl = _Undefined,
    DateTime? fetchedAt,
  }) {
    return Job(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      role: role ?? this.role,
      company: company ?? this.company,
      location: location ?? this.location,
      workMode: workMode ?? this.workMode,
      stipend: stipend ?? this.stipend,
      duration: duration ?? this.duration,
      description: description ?? this.description,
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      postedAgo: postedAgo ?? this.postedAgo,
      applyUrl: applyUrl is String? ? applyUrl : this.applyUrl,
      fetchedAt: fetchedAt ?? this.fetchedAt,
    );
  }
}

class JobUpdateTable extends _is.UpdateTable<JobTable> {
  JobUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> company(String value) => _is.ColumnValue(
    table.company,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> workMode(String value) => _is.ColumnValue(
    table.workMode,
    value,
  );

  _is.ColumnValue<String, String> stipend(String value) => _is.ColumnValue(
    table.stipend,
    value,
  );

  _is.ColumnValue<String, String> duration(String value) => _is.ColumnValue(
    table.duration,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> requiredSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.requiredSkills,
    value,
  );

  _is.ColumnValue<String, String> postedAgo(String value) => _is.ColumnValue(
    table.postedAgo,
    value,
  );

  _is.ColumnValue<String, String> applyUrl(String? value) => _is.ColumnValue(
    table.applyUrl,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> fetchedAt(DateTime value) =>
      _is.ColumnValue(
        table.fetchedAt,
        value,
      );
}

class JobTable extends _is.Table<int?> {
  JobTable({super.tableRelation}) : super(tableName: 'job') {
    updateTable = JobUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    company = _is.ColumnString(
      'company',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    workMode = _is.ColumnString(
      'workMode',
      this,
    );
    stipend = _is.ColumnString(
      'stipend',
      this,
    );
    duration = _is.ColumnString(
      'duration',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    requiredSkills = _is.ColumnSerializable<List<String>>(
      'requiredSkills',
      this,
    );
    postedAgo = _is.ColumnString(
      'postedAgo',
      this,
    );
    applyUrl = _is.ColumnString(
      'applyUrl',
      this,
    );
    fetchedAt = _is.ColumnDateTime(
      'fetchedAt',
      this,
    );
  }

  late final JobUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString role;

  late final _is.ColumnString company;

  late final _is.ColumnString location;

  late final _is.ColumnString workMode;

  late final _is.ColumnString stipend;

  late final _is.ColumnString duration;

  late final _is.ColumnString description;

  late final _is.ColumnSerializable<List<String>> requiredSkills;

  late final _is.ColumnString postedAgo;

  late final _is.ColumnString applyUrl;

  late final _is.ColumnDateTime fetchedAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    role,
    company,
    location,
    workMode,
    stipend,
    duration,
    description,
    requiredSkills,
    postedAgo,
    applyUrl,
    fetchedAt,
  ];
}

class JobInclude extends _is.IncludeObject {
  JobInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Job.t;
}

class JobIncludeList extends _is.IncludeList {
  JobIncludeList._({
    _is.WhereExpressionBuilder<JobTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Job.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Job.t;
}

class JobRepository {
  const JobRepository._();

  /// Returns a list of [Job]s matching the given query parameters.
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
  Future<List<Job>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Job>(
      where: where?.call(Job.t),
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Job]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Job.t`.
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
  _ida.Stream<List<Job>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Job>(
      where: where?.call(Job.t),
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Job] matching the given query parameters.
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
  Future<Job?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobTable>? where,
    int? offset,
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Job>(
      where: where?.call(Job.t),
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Job] by its [id] or null if no such row exists.
  Future<Job?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Job>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Job]s in the list and returns the inserted rows.
  ///
  /// The returned [Job]s will have their `id` fields set.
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
  Future<List<Job>> insert(
    _is.DatabaseSession session,
    List<Job> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Job>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Job] and returns the inserted row.
  ///
  /// The returned [Job] will have its `id` field set.
  Future<Job> insertRow(
    _is.DatabaseSession session,
    Job row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Job>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Job]s in the list and returns the resulting rows.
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
  /// The returned [Job]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Job>> upsert(
    _is.DatabaseSession session,
    List<Job> rows, {
    required _is.ColumnSelections<JobTable> conflictColumns,
    _is.ColumnSelections<JobTable>? updateColumns,
    _is.WhereExpressionBuilder<JobTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Job>(
      rows,
      conflictColumns: conflictColumns(Job.t),
      updateColumns: updateColumns?.call(Job.t),
      updateWhere: updateWhere?.call(Job.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Job] and returns the resulting row.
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
  /// The returned [Job] will have its `id` field set.
  Future<Job?> upsertRow(
    _is.DatabaseSession session,
    Job row, {
    required _is.ColumnSelections<JobTable> conflictColumns,
    _is.ColumnSelections<JobTable>? updateColumns,
    _is.WhereExpressionBuilder<JobTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Job>(
      row,
      conflictColumns: conflictColumns(Job.t),
      updateColumns: updateColumns?.call(Job.t),
      updateWhere: updateWhere?.call(Job.t),
      transaction: transaction,
    );
  }

  /// Updates all [Job]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Job>> update(
    _is.DatabaseSession session,
    List<Job> rows, {
    _is.ColumnSelections<JobTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Job>(
      rows,
      columns: columns?.call(Job.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Job]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Job> updateRow(
    _is.DatabaseSession session,
    Job row, {
    _is.ColumnSelections<JobTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Job>(
      row,
      columns: columns?.call(Job.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Job] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Job?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<JobUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Job>(
      id,
      columnValues: columnValues(Job.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Job]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Job>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<JobUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<JobTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Job>(
      columnValues: columnValues(Job.t.updateTable),
      where: where(Job.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Job]s in the list and returns the deleted rows.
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
  Future<List<Job>> delete(
    _is.DatabaseSession session,
    List<Job> rows, {
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Job>(
      rows,
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Job].
  Future<Job> deleteRow(
    _is.DatabaseSession session,
    Job row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Job>(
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
  Future<List<Job>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobTable> where,
    _is.OrderByBuilder<JobTable>? orderBy,
    _is.OrderByListBuilder<JobTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Job>(
      where: where(Job.t),
      orderBy: orderBy?.call(Job.t),
      orderByList: orderByList?.call(Job.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Job>(
      where: where?.call(Job.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Job] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Job>(
      where: where(Job.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

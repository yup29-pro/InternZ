/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hello_serverpod_client/src/protocol/answer_feedback.dart'
    as _imuqhi5d;
import 'package:hello_serverpod_client/src/protocol/application.dart'
    as _ifw1wan2;
import 'package:hello_serverpod_client/src/protocol/ideas/idea.dart'
    as _iygbz4re;
import 'package:hello_serverpod_client/src/protocol/interview_session.dart'
    as _i29j3g29;
import 'package:hello_serverpod_client/src/protocol/job.dart' as _i7n9vlb8;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'answer_feedback.dart' as _idm2aivd;
import 'application.dart' as _ice4s91e;
import 'ideas/idea.dart' as _it64ixt2;
import 'interview_session.dart' as _i9n1b78p;
import 'job.dart' as _iozmmds3;
import 'user_profile.dart' as _ir2mn8w1;
import 'user_stats.dart' as _ivxemw1j;
export 'answer_feedback.dart';
export 'application.dart';
export 'ideas/idea.dart';
export 'interview_session.dart';
export 'job.dart';
export 'user_profile.dart';
export 'user_stats.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_idm2aivd.AnswerFeedback>,
          _isc.getType<_ice4s91e.Application>,
          _isc.getType<_it64ixt2.Idea>,
          _isc.getType<_i9n1b78p.InterviewSession>,
          _isc.getType<_iozmmds3.Job>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ivxemw1j.UserStats>,
          _isc.getType<_idm2aivd.AnswerFeedback?>,
          _isc.getType<_ice4s91e.Application?>,
          _isc.getType<_it64ixt2.Idea?>,
          _isc.getType<_i9n1b78p.InterviewSession?>,
          _isc.getType<_iozmmds3.Job?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_ivxemw1j.UserStats?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i29j3g29.InterviewSession>>,
          _isc.getType<List<_imuqhi5d.AnswerFeedback>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i7n9vlb8.Job>>,
          _isc.getType<List<_ifw1wan2.Application>>,
          _isc.getType<List<_iygbz4re.Idea>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AnswerFeedback',
          'Application',
          'Idea',
          'InterviewSession',
          'Job',
          'UserProfile',
          'UserStats',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _idm2aivd.AnswerFeedback) {
      return _idm2aivd.AnswerFeedback.fromJson(data) as T;
    }
    if (t == _ice4s91e.Application) {
      return _ice4s91e.Application.fromJson(data) as T;
    }
    if (t == _it64ixt2.Idea) {
      return _it64ixt2.Idea.fromJson(data) as T;
    }
    if (t == _i9n1b78p.InterviewSession) {
      return _i9n1b78p.InterviewSession.fromJson(data) as T;
    }
    if (t == _iozmmds3.Job) {
      return _iozmmds3.Job.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _ivxemw1j.UserStats) {
      return _ivxemw1j.UserStats.fromJson(data) as T;
    }
    if (t == _isc.getType<_idm2aivd.AnswerFeedback?>()) {
      return (data != null ? _idm2aivd.AnswerFeedback.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ice4s91e.Application?>()) {
      return (data != null ? _ice4s91e.Application.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it64ixt2.Idea?>()) {
      return (data != null ? _it64ixt2.Idea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9n1b78p.InterviewSession?>()) {
      return (data != null ? _i9n1b78p.InterviewSession.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iozmmds3.Job?>()) {
      return (data != null ? _iozmmds3.Job.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivxemw1j.UserStats?>()) {
      return (data != null ? _ivxemw1j.UserStats.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i29j3g29.InterviewSession>) {
      return (data as List)
              .map((e) => deserialize<_i29j3g29.InterviewSession>(e))
              .toList()
          as T;
    }
    if (t == List<_imuqhi5d.AnswerFeedback>) {
      return (data as List)
              .map((e) => deserialize<_imuqhi5d.AnswerFeedback>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i7n9vlb8.Job>) {
      return (data as List).map((e) => deserialize<_i7n9vlb8.Job>(e)).toList()
          as T;
    }
    if (t == List<_ifw1wan2.Application>) {
      return (data as List)
              .map((e) => deserialize<_ifw1wan2.Application>(e))
              .toList()
          as T;
    }
    if (t == List<_iygbz4re.Idea>) {
      return (data as List).map((e) => deserialize<_iygbz4re.Idea>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _idm2aivd.AnswerFeedback => 'AnswerFeedback',
      _ice4s91e.Application => 'Application',
      _it64ixt2.Idea => 'Idea',
      _i9n1b78p.InterviewSession => 'InterviewSession',
      _iozmmds3.Job => 'Job',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ivxemw1j.UserStats => 'UserStats',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'hello_serverpod.',
        '',
      );
    }

    switch (data) {
      case _idm2aivd.AnswerFeedback():
        return 'AnswerFeedback';
      case _ice4s91e.Application():
        return 'Application';
      case _it64ixt2.Idea():
        return 'Idea';
      case _i9n1b78p.InterviewSession():
        return 'InterviewSession';
      case _iozmmds3.Job():
        return 'Job';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _ivxemw1j.UserStats():
        return 'UserStats';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AnswerFeedback') {
      return deserialize<_idm2aivd.AnswerFeedback>(data['data']);
    }
    if (dataClassName == 'Application') {
      return deserialize<_ice4s91e.Application>(data['data']);
    }
    if (dataClassName == 'Idea') {
      return deserialize<_it64ixt2.Idea>(data['data']);
    }
    if (dataClassName == 'InterviewSession') {
      return deserialize<_i9n1b78p.InterviewSession>(data['data']);
    }
    if (dataClassName == 'Job') {
      return deserialize<_iozmmds3.Job>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserStats') {
      return deserialize<_ivxemw1j.UserStats>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('hello_serverpod', this);
    _iacc.Protocol().registerHostProtocol('hello_serverpod', this);
  }

  @override
  String getModuleName() => 'hello_serverpod';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

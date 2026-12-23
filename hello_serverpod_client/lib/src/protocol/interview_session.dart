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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class InterviewSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userInfoId;

  String roleTitle;

  String difficulty;

  int overallScore;

  DateTime createdAt;

  /// Returns a shallow copy of this [InterviewSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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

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

abstract class UserStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserStats._({
    this.id,
    required this.userInfoId,
    required this.streak,
    required this.xp,
    required this.readinessScore,
    required this.interviewsDone,
  });

  factory UserStats({
    int? id,
    required int userInfoId,
    required int streak,
    required int xp,
    required int readinessScore,
    required int interviewsDone,
  }) = _UserStatsImpl;

  factory UserStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserStats(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      streak: jsonSerialization['streak'] as int,
      xp: jsonSerialization['xp'] as int,
      readinessScore: jsonSerialization['readinessScore'] as int,
      interviewsDone: jsonSerialization['interviewsDone'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userInfoId;

  int streak;

  int xp;

  int readinessScore;

  int interviewsDone;

  /// Returns a shallow copy of this [UserStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserStats copyWith({
    int? id,
    int? userInfoId,
    int? streak,
    int? xp,
    int? readinessScore,
    int? interviewsDone,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserStats',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'streak': streak,
      'xp': xp,
      'readinessScore': readinessScore,
      'interviewsDone': interviewsDone,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserStats',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'streak': streak,
      'xp': xp,
      'readinessScore': readinessScore,
      'interviewsDone': interviewsDone,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserStatsImpl extends UserStats {
  _UserStatsImpl({
    int? id,
    required int userInfoId,
    required int streak,
    required int xp,
    required int readinessScore,
    required int interviewsDone,
  }) : super._(
         id: id,
         userInfoId: userInfoId,
         streak: streak,
         xp: xp,
         readinessScore: readinessScore,
         interviewsDone: interviewsDone,
       );

  /// Returns a shallow copy of this [UserStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserStats copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    int? streak,
    int? xp,
    int? readinessScore,
    int? interviewsDone,
  }) {
    return UserStats(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      streak: streak ?? this.streak,
      xp: xp ?? this.xp,
      readinessScore: readinessScore ?? this.readinessScore,
      interviewsDone: interviewsDone ?? this.interviewsDone,
    );
  }
}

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

abstract class Application
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Application._({
    this.id,
    required this.userInfoId,
    required this.jobId,
    required this.status,
    required this.updatedAt,
  });

  factory Application({
    int? id,
    required int userInfoId,
    required int jobId,
    required String status,
    required DateTime updatedAt,
  }) = _ApplicationImpl;

  factory Application.fromJson(Map<String, dynamic> jsonSerialization) {
    return Application(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      jobId: jsonSerialization['jobId'] as int,
      status: jsonSerialization['status'] as String,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userInfoId;

  int jobId;

  String status;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Application]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Application copyWith({
    int? id,
    int? userInfoId,
    int? jobId,
    String? status,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Application',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'jobId': jobId,
      'status': status,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Application',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'jobId': jobId,
      'status': status,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApplicationImpl extends Application {
  _ApplicationImpl({
    int? id,
    required int userInfoId,
    required int jobId,
    required String status,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userInfoId: userInfoId,
         jobId: jobId,
         status: status,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Application]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Application copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    int? jobId,
    String? status,
    DateTime? updatedAt,
  }) {
    return Application(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      jobId: jobId ?? this.jobId,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

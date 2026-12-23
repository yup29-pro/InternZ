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
import 'package:hello_serverpod_client/src/protocol/protocol.dart' as _irfvbxxn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Job
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      requiredSkills: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      postedAgo: jsonSerialization['postedAgo'] as String,
      applyUrl: jsonSerialization['applyUrl'] as String?,
      fetchedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['fetchedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Job]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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

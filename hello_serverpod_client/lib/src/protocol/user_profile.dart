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

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.userInfoId,
    required this.name,
    this.college,
    this.graduationYear,
    required this.skills,
    required this.targetRoles,
    required this.projectsJson,
    required this.linksJson,
    required this.profileComplete,
  });

  factory UserProfile({
    int? id,
    required int userInfoId,
    required String name,
    String? college,
    int? graduationYear,
    required List<String> skills,
    required List<String> targetRoles,
    required String projectsJson,
    required String linksJson,
    required bool profileComplete,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      name: jsonSerialization['name'] as String,
      college: jsonSerialization['college'] as String?,
      graduationYear: jsonSerialization['graduationYear'] as int?,
      skills: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      targetRoles: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['targetRoles'],
      ),
      projectsJson: jsonSerialization['projectsJson'] as String,
      linksJson: jsonSerialization['linksJson'] as String,
      profileComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['profileComplete'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userInfoId;

  String name;

  String? college;

  int? graduationYear;

  List<String> skills;

  List<String> targetRoles;

  String projectsJson;

  String linksJson;

  bool profileComplete;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    int? userInfoId,
    String? name,
    String? college,
    int? graduationYear,
    List<String>? skills,
    List<String>? targetRoles,
    String? projectsJson,
    String? linksJson,
    bool? profileComplete,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'name': name,
      if (college != null) 'college': college,
      if (graduationYear != null) 'graduationYear': graduationYear,
      'skills': skills.toJson(),
      'targetRoles': targetRoles.toJson(),
      'projectsJson': projectsJson,
      'linksJson': linksJson,
      'profileComplete': profileComplete,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'name': name,
      if (college != null) 'college': college,
      if (graduationYear != null) 'graduationYear': graduationYear,
      'skills': skills.toJson(),
      'targetRoles': targetRoles.toJson(),
      'projectsJson': projectsJson,
      'linksJson': linksJson,
      'profileComplete': profileComplete,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required int userInfoId,
    required String name,
    String? college,
    int? graduationYear,
    required List<String> skills,
    required List<String> targetRoles,
    required String projectsJson,
    required String linksJson,
    required bool profileComplete,
  }) : super._(
         id: id,
         userInfoId: userInfoId,
         name: name,
         college: college,
         graduationYear: graduationYear,
         skills: skills,
         targetRoles: targetRoles,
         projectsJson: projectsJson,
         linksJson: linksJson,
         profileComplete: profileComplete,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    String? name,
    Object? college = _Undefined,
    Object? graduationYear = _Undefined,
    List<String>? skills,
    List<String>? targetRoles,
    String? projectsJson,
    String? linksJson,
    bool? profileComplete,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      name: name ?? this.name,
      college: college is String? ? college : this.college,
      graduationYear: graduationYear is int?
          ? graduationYear
          : this.graduationYear,
      skills: skills ?? this.skills.map((e0) => e0).toList(),
      targetRoles: targetRoles ?? this.targetRoles.map((e0) => e0).toList(),
      projectsJson: projectsJson ?? this.projectsJson,
      linksJson: linksJson ?? this.linksJson,
      profileComplete: profileComplete ?? this.profileComplete,
    );
  }
}

import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages InternZ! user profiles and stats.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the logged-in user's [UserProfile], or null if not yet created.
  Future<UserProfile?> getProfile(Session session) async {
    final userId = _requireUserId(session);
    return UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userId),
    );
  }

  /// Upserts the logged-in user's [UserProfile] and initializes [UserStats].
  Future<UserProfile> saveProfile(Session session, UserProfile profile) async {
    final userId = _requireUserId(session);
    final isComplete = _isProfileComplete(profile);

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userId),
    );

    final toSave = profile.copyWith(
      id: existing?.id,
      userInfoId: userId,
      profileComplete: isComplete,
    );

    final saved = existing == null
        ? await UserProfile.db.insertRow(session, toSave)
        : await UserProfile.db.updateRow(session, toSave);

    await _ensureStats(session, userId);
    return saved;
  }

  /// Returns the logged-in user's [UserStats], creating defaults if missing.
  Future<UserStats> getStats(Session session) async {
    final userId = _requireUserId(session);
    return _ensureStats(session, userId);
  }

  int _requireUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required.');
    }
    return authInfo.userIdentifier.hashCode;
  }

  bool _isProfileComplete(UserProfile profile) {
    if (profile.skills.length < 3 || profile.targetRoles.isEmpty) {
      return false;
    }
    try {
      final decoded = jsonDecode(profile.projectsJson);
      return decoded is List && decoded.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<UserStats> _ensureStats(Session session, int userId) async {
    final existing = await UserStats.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userId),
    );
    if (existing != null) return existing;

    return UserStats.db.insertRow(
      session,
      UserStats(
        userInfoId: userId,
        streak: 0,
        xp: 0,
        readinessScore: 0,
        interviewsDone: 0,
      ),
    );
  }
}

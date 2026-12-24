import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages voice mock interview sessions and AI scoring.
class InterviewEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns past [InterviewSession] rows for the logged-in user.
  Future<List<InterviewSession>> getSessions(Session session) async {
    final userId = _requireUserId(session);
    return InterviewSession.db.find(
      session,
      where: (t) => t.userInfoId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 20,
    );
  }

  /// Returns saved [AnswerFeedback] rows for a given [sessionId].
  Future<List<AnswerFeedback>> getSessionFeedback(
    Session session,
    int sessionId,
  ) async {
    return AnswerFeedback.db.find(
      session,
      where: (t) => t.sessionId.equals(sessionId),
      orderBy: (t) => t.id.asc(),
    );
  }

  /// Creates an [InterviewSession] and returns the created session.
  Future<InterviewSession> startSession(
    Session session,
    String roleTitle,
    String difficulty,
  ) async {
    final userId = _requireUserId(session);
    return InterviewSession.db.insertRow(
      session,
      InterviewSession(
        userInfoId: userId,
        roleTitle: roleTitle,
        difficulty: difficulty,
        overallScore: 0,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Returns 4 tailored interview questions for [roleTitle] and [difficulty].
  Future<List<String>> getQuestions(
    Session session,
    String roleTitle,
    String difficulty,
  ) async {
    return [
      'Walk me through a $roleTitle project where you had to optimize performance or architecture.',
      'How do you structure reusable components or modules so a team can ship faster?',
      'Tell me about a tough bug you debugged ($difficulty level) and what you changed afterward.',
      'What trade-offs do you consider when choosing between client-side and server-side logic?',
    ];
  }

  /// Scores [transcript] for [question] via Gemini (with fallback) and saves [AnswerFeedback].
  Future<AnswerFeedback> submitAnswer(
    Session session,
    int sessionId,
    String question,
    String transcript,
  ) async {
    final apiKey = session.serverpod.getPassword('geminiApiKey') ??
        Platform.environment['GEMINI_API_KEY'];

    Map<String, dynamic>? aiResult;
    if (apiKey != null && apiKey.isNotEmpty) {
      try {
        aiResult = await _scoreWithGemini(apiKey, question, transcript);
      } catch (e) {
        session.log('Gemini scoring failed, using fallback: $e');
      }
    }

    aiResult ??= _fallbackScore(transcript);

    return AnswerFeedback.db.insertRow(
      session,
      AnswerFeedback(
        sessionId: sessionId,
        question: question,
        transcript: transcript,
        score: (aiResult['score'] as num?)?.toInt().clamp(0, 100) ?? 78,
        strengths: (aiResult['strengths'] as String?) ??
            'Clear structure and relevant technical examples.',
        improve: (aiResult['improve'] as String?) ??
            'Add concrete metrics or latency/impact numbers.',
        betterAnswer: (aiResult['betterAnswer'] as String?) ??
            'I profiled the bottleneck, isolated state updates, and reduced rebuilds by 50%.',
      ),
    );
  }

  /// Averages session scores, updates [InterviewSession], and awards XP/readiness.
  Future<InterviewSession> finishSession(Session session, int sessionId) async {
    final userId = _requireUserId(session);
    final existing = await InterviewSession.db.findById(session, sessionId);
    if (existing == null || existing.userInfoId != userId) {
      throw Exception('Interview session not found.');
    }

    final answers = await AnswerFeedback.db.find(
      session,
      where: (t) => t.sessionId.equals(sessionId),
    );

    final avgScore = answers.isEmpty
        ? 0
        : (answers.map((a) => a.score).reduce((a, b) => a + b) /
                answers.length)
            .round();

    final updatedSession = await InterviewSession.db.updateRow(
      session,
      existing.copyWith(overallScore: avgScore),
    );

    final stats = await UserStats.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userId),
    );

    if (stats != null) {
      final earnedXp = avgScore == 0 ? 0 : (20 + (avgScore ~/ 2));
      final newReadiness = avgScore == 0
          ? stats.readinessScore
          : ((stats.readinessScore + avgScore) / 2).round();
      await UserStats.db.updateRow(
        session,
        stats.copyWith(
          interviewsDone: stats.interviewsDone + 1,
          xp: stats.xp + earnedXp,
          streak: (avgScore > 0 && stats.streak == 0) ? 1 : stats.streak,
          readinessScore: newReadiness.clamp(0, 100),
        ),
      );
    }

    return updatedSession;
  }

  int _requireUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required.');
    }
    return authInfo.userIdentifier.hashCode;
  }

  Future<Map<String, dynamic>?> _scoreWithGemini(
    String apiKey,
    String question,
    String transcript,
  ) async {
    final uri = Uri.https(
      'generativelanguage.googleapis.com',
      '/v1beta/models/gemini-2.0-flash:generateContent',
      {'key': apiKey},
    );

    final prompt =
        'Score this internship interview answer. Return ONLY valid JSON with keys: '
        'score (int 0-100), strengths (string), improve (string), betterAnswer (string).\n'
        'Question: $question\nAnswer: $transcript';

    final httpClient = HttpClient();
    try {
      final request = await httpClient.postUrl(uri);
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt},
            ],
          },
        ],
        'generationConfig': {'responseMimeType': 'application/json'},
      }));

      final response = await request.close();
      if (response.statusCode != 200) return null;

      final body = await response.transform(utf8.decoder).join();
      final json = jsonDecode(body) as Map<String, dynamic>;
      final text = json['candidates']?[0]?['content']?['parts']?[0]?['text']
          as String?;
      if (text == null) return null;

      return jsonDecode(text) as Map<String, dynamic>;
    } finally {
      httpClient.close();
    }
  }

  Map<String, dynamic> _fallbackScore(String transcript) {
    final trimmed = transcript.trim();
    final lower = trimmed.toLowerCase();
    final words =
        trimmed.isEmpty ? <String>[] : trimmed.split(RegExp(r'\s+'));

    if (words.length < 4 ||
        lower.contains("don't know") ||
        lower.contains('dont know') ||
        lower.contains('no idea')) {
      return {
        'score': words.isEmpty ? 0 : 10,
        'strengths': 'No substantive technical answer was provided.',
        'improve':
            'Attempt a structured explanation with at least one concrete example or trade-off.',
        'betterAnswer':
            'Start with the core concept, explain how you applied it in a project, and mention one measurable outcome.',
      };
    }

    final score = (55 + (words.length.clamp(4, 45) * 0.8)).round().clamp(55, 92);
    return {
      'score': score,
      'strengths': 'Good technical framing and direct response to the prompt.',
      'improve': 'Include measurable outcomes (latency, users, or % gains).',
      'betterAnswer':
          'In my project, I profiled the bottleneck, refactored the data flow, and cut response time by 40%.',
    };
  }
}

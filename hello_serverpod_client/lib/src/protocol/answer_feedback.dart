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

abstract class AnswerFeedback
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionId;

  String question;

  String transcript;

  int score;

  String strengths;

  String improve;

  String betterAnswer;

  /// Returns a shallow copy of this [AnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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

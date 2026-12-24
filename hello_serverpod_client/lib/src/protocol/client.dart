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
import 'package:hello_serverpod_client/src/protocol/answer_feedback.dart'
    as _imuqhi5d;
import 'package:hello_serverpod_client/src/protocol/application.dart'
    as _ifw1wan2;
import 'package:hello_serverpod_client/src/protocol/ideas/idea.dart'
    as _iygbz4re;
import 'package:hello_serverpod_client/src/protocol/interview_session.dart'
    as _i29j3g29;
import 'package:hello_serverpod_client/src/protocol/job.dart' as _i7n9vlb8;
import 'package:hello_serverpod_client/src/protocol/user_profile.dart'
    as _inbyi6jm;
import 'package:hello_serverpod_client/src/protocol/user_stats.dart'
    as _iu4r02o4;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Exposes Serverpod's Firebase identity provider endpoints.
/// {@category Endpoint}
class EndpointFirebaseIdp extends _iaic.EndpointFirebaseIdpBase {
  EndpointFirebaseIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'firebaseIdp';

  /// Validates a Firebase ID token and either logs in the associated user or
  /// creates a new user account if the Firebase account ID is not yet known.
  ///
  /// If a new user is created an associated [UserProfile] is also created.
  @override
  _ida.Future<_iacc.AuthSuccess> login({required String idToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'firebaseIdp',
        'login',
        {'idToken': idToken},
      );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'firebaseIdp',
    'hasAccount',
    {},
  );
}

/// Exposes Serverpod's email/password identity provider endpoints.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// Manages voice mock interview sessions and AI scoring.
/// {@category Endpoint}
class EndpointInterview extends _isc.EndpointRef {
  EndpointInterview(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'interview';

  /// Returns past [InterviewSession] rows for the logged-in user.
  _ida.Future<List<_i29j3g29.InterviewSession>> getSessions() =>
      caller.callServerEndpoint<List<_i29j3g29.InterviewSession>>(
        'interview',
        'getSessions',
        {},
      );

  /// Returns saved [AnswerFeedback] rows for a given [sessionId].
  _ida.Future<List<_imuqhi5d.AnswerFeedback>> getSessionFeedback(
    int sessionId,
  ) => caller.callServerEndpoint<List<_imuqhi5d.AnswerFeedback>>(
    'interview',
    'getSessionFeedback',
    {'sessionId': sessionId},
  );

  /// Creates an [InterviewSession] and returns the created session.
  _ida.Future<_i29j3g29.InterviewSession> startSession(
    String roleTitle,
    String difficulty,
  ) => caller.callServerEndpoint<_i29j3g29.InterviewSession>(
    'interview',
    'startSession',
    {
      'roleTitle': roleTitle,
      'difficulty': difficulty,
    },
  );

  /// Returns 4 tailored interview questions for [roleTitle] and [difficulty].
  _ida.Future<List<String>> getQuestions(
    String roleTitle,
    String difficulty,
  ) => caller.callServerEndpoint<List<String>>(
    'interview',
    'getQuestions',
    {
      'roleTitle': roleTitle,
      'difficulty': difficulty,
    },
  );

  /// Scores [transcript] for [question] via Gemini (with fallback) and saves [AnswerFeedback].
  _ida.Future<_imuqhi5d.AnswerFeedback> submitAnswer(
    int sessionId,
    String question,
    String transcript,
  ) => caller.callServerEndpoint<_imuqhi5d.AnswerFeedback>(
    'interview',
    'submitAnswer',
    {
      'sessionId': sessionId,
      'question': question,
      'transcript': transcript,
    },
  );

  /// Averages session scores, updates [InterviewSession], and awards XP/readiness.
  _ida.Future<_i29j3g29.InterviewSession> finishSession(int sessionId) =>
      caller.callServerEndpoint<_i29j3g29.InterviewSession>(
        'interview',
        'finishSession',
        {'sessionId': sessionId},
      );
}

/// Serves cached SerpApi internships and tracks user applications.
/// {@category Endpoint}
class EndpointJobs extends _isc.EndpointRef {
  EndpointJobs(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jobs';

  /// Returns cached internships, refreshing from SerpApi if empty or >24h old.
  _ida.Future<List<_i7n9vlb8.Job>> getJobs({
    String? query,
    String? workMode,
  }) => caller.callServerEndpoint<List<_i7n9vlb8.Job>>(
    'jobs',
    'getJobs',
    {
      'query': query,
      'workMode': workMode,
    },
  );

  /// Returns top matched jobs for the logged-in user based on skills/roles.
  _ida.Future<List<_i7n9vlb8.Job>> getTopMatches() =>
      caller.callServerEndpoint<List<_i7n9vlb8.Job>>(
        'jobs',
        'getTopMatches',
        {},
      );

  /// Upserts an [Application] row for (userInfoId, jobId).
  _ida.Future<_ifw1wan2.Application> saveApplication(
    int jobId,
    String status,
  ) => caller.callServerEndpoint<_ifw1wan2.Application>(
    'jobs',
    'saveApplication',
    {
      'jobId': jobId,
      'status': status,
    },
  );

  /// Returns all [Application] rows for the logged-in user.
  _ida.Future<List<_ifw1wan2.Application>> getApplications() =>
      caller.callServerEndpoint<List<_ifw1wan2.Application>>(
        'jobs',
        'getApplications',
        {},
      );
}

/// Manages InternZ! user profiles and stats.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns the logged-in user's [UserProfile], or null if not yet created.
  _ida.Future<_inbyi6jm.UserProfile?> getProfile() =>
      caller.callServerEndpoint<_inbyi6jm.UserProfile?>(
        'profile',
        'getProfile',
        {},
      );

  /// Upserts the logged-in user's [UserProfile] and initializes [UserStats].
  _ida.Future<_inbyi6jm.UserProfile> saveProfile(
    _inbyi6jm.UserProfile profile,
  ) => caller.callServerEndpoint<_inbyi6jm.UserProfile>(
    'profile',
    'saveProfile',
    {'profile': profile},
  );

  /// Returns the logged-in user's [UserStats], creating defaults if missing.
  _ida.Future<_iu4r02o4.UserStats> getStats() =>
      caller.callServerEndpoint<_iu4r02o4.UserStats>(
        'profile',
        'getStats',
        {},
      );
}

/// Exposes Serverpod's JWT token refresh endpoint.
/// {@category Endpoint}
class EndpointRefreshJwtTokens extends _iacc.EndpointRefreshJwtTokens {
  EndpointRefreshJwtTokens(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'refreshJwtTokens';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'refreshJwtTokens',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// A small database-backed API for collecting and discovering project ideas.
/// {@category Endpoint}
class EndpointIdea extends _isc.EndpointRef {
  EndpointIdea(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'idea';

  /// Stores an idea and returns the saved database row.
  _ida.Future<_iygbz4re.Idea> create(
    String title,
    String category,
  ) => caller.callServerEndpoint<_iygbz4re.Idea>(
    'idea',
    'create',
    {
      'title': title,
      'category': category,
    },
  );

  /// Lists the most recently created ideas.
  _ida.Future<List<_iygbz4re.Idea>> list() =>
      caller.callServerEndpoint<List<_iygbz4re.Idea>>(
        'idea',
        'list',
        {},
      );

  /// Returns a saved idea, creating a seed idea on an empty database.
  _ida.Future<_iygbz4re.Idea> random() =>
      caller.callServerEndpoint<_iygbz4re.Idea>(
        'idea',
        'random',
        {},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointFirebaseIdp firebaseIdp = EndpointFirebaseIdp(this);

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointInterview interview = EndpointInterview(this);

  late final EndpointJobs jobs = EndpointJobs(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointRefreshJwtTokens refreshJwtTokens =
      EndpointRefreshJwtTokens(this);

  late final EndpointIdea idea = EndpointIdea(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'firebaseIdp': firebaseIdp,
    'emailIdp': emailIdp,
    'interview': interview,
    'jobs': jobs,
    'profile': profile,
    'refreshJwtTokens': refreshJwtTokens,
    'idea': idea,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

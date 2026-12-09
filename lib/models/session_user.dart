class SessionUser {
  const SessionUser({
    required this.host,
    required this.username,
    this.password = '',
    this.sessionId = '',
    this.token = '',
    this.auth = '',
    this.userLevel = '',
    this.language = 'EN',
    this.rawLoginResponse = const <String, dynamic>{},
    this.updatedAtIso,
  });

  final String host;
  final String username;
  final String password;
  final String sessionId;
  final String token;
  final String auth;
  final String userLevel;
  final String language;
  final Map<String, dynamic> rawLoginResponse;
  final String? updatedAtIso;

  SessionUser copyWith({
    String? host,
    String? username,
    String? password,
    String? sessionId,
    String? token,
    String? auth,
    String? userLevel,
    String? language,
    Map<String, dynamic>? rawLoginResponse,
    String? updatedAtIso,
  }) {
    return SessionUser(
      host: host ?? this.host,
      username: username ?? this.username,
      password: password ?? this.password,
      sessionId: sessionId ?? this.sessionId,
      token: token ?? this.token,
      auth: auth ?? this.auth,
      userLevel: userLevel ?? this.userLevel,
      language: language ?? this.language,
      rawLoginResponse: rawLoginResponse ?? this.rawLoginResponse,
      updatedAtIso: updatedAtIso ?? this.updatedAtIso,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'host': host,
      'username': username,
      'password': password,
      'sessionId': sessionId,
      'token': token,
      'auth': auth,
      'userLevel': userLevel,
      'language': language,
      'rawLoginResponse': rawLoginResponse,
      'updatedAtIso': updatedAtIso,
    };
  }

  factory SessionUser.fromJson(Map<String, dynamic> json) {
    final raw = json['rawLoginResponse'];
    return SessionUser(
      host: json['host']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      sessionId: json['sessionId']?.toString() ?? '',
      token: json['token']?.toString() ?? '',
      auth: json['auth']?.toString() ?? json['AUTH']?.toString() ?? '',
      userLevel:
          json['userLevel']?.toString() ?? json['user_level']?.toString() ?? '',
      language: json['language']?.toString() ?? 'EN',
      rawLoginResponse: raw is Map<String, dynamic>
          ? raw
          : raw is Map
          ? Map<String, dynamic>.from(raw)
          : const <String, dynamic>{},
      updatedAtIso: json['updatedAtIso']?.toString(),
    );
  }
}

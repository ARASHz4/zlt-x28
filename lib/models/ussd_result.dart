class UssdResult {
  const UssdResult({
    required this.code,
    required this.content,
    required this.needReply,
  });

  final String code;
  final String content;
  final bool needReply;

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{'message': code, 'content': content};
    if (needReply) {
      result['need_reply'] = '1';
    }
    return result;
  }

  UssdResult copyWith({String? code, String? content, bool? needReply}) {
    return UssdResult(
      code: code ?? this.code,
      content: content ?? this.content,
      needReply: needReply ?? this.needReply,
    );
  }
}

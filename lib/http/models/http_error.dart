class HttpError {
  final int statusCode;
  final String message;
  final String? details;
  final dynamic data;

  const HttpError({
    required this.statusCode,
    required this.message,
    this.details,
    this.data,
  });

  factory HttpError.fromJson(int statusCode, dynamic data) {
    String message = 'Request failed';
    String? details;

    if (data is Map) {
      final m = data['message'] ?? data['error'] ?? data['msg'];
      if (m != null && m.toString().trim().isNotEmpty) {
        message = m.toString();
      } else if (data['success'] == false) {
        message = 'Router command failed';
      }

      final d = data['detail'] ?? data['details'] ?? data['result'];
      if (d != null &&
          d.toString().trim().isNotEmpty &&
          d.toString() != message) {
        details = d.toString();
      }
    } else if (data is String && data.trim().isNotEmpty) {
      message = data;
    } else if (data != null) {
      details = data.toString();
    }

    return HttpError(
      statusCode: statusCode,
      message: message,
      details: details,
      data: data,
    );
  }

  String displayMessage() {
    return [
      message,
      if (details != null && details!.isNotEmpty) details!,
    ].join('\n');
  }

  @override
  String toString() {
    return 'HttpError($statusCode): ${displayMessage().replaceAll('\n', ' | ')}';
  }
}

class SshSettings {
  const SshSettings({this.ssh});

  final String? ssh;

  factory SshSettings.fromJson(Map<String, dynamic> json) {
    return SshSettings(ssh: json['ssh']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ssh != null) {
      result['ssh'] = ssh;
    }
    return result;
  }

  SshSettings copyWith({String? ssh}) {
    return SshSettings(ssh: ssh ?? this.ssh);
  }
}

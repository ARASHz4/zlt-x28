class MeshSetting {
  const MeshSetting({
    this.meshSwitch,
    this.meshRole,
    this.curMode,
    this.reboot,
    this.reinitWifiFlag,
  });

  final bool? meshSwitch;
  final String? meshRole;
  final String? curMode;
  final String? reboot;
  final String? reinitWifiFlag;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory MeshSetting.fromJson(Map<String, dynamic> json) {
    return MeshSetting(
      meshSwitch: json['mesh_switch'] == null ? null : _on(json['mesh_switch']),
      meshRole: json['mesh_role']?.toString(),
      curMode: json['curMode']?.toString(),
      reboot: json['reboot']?.toString(),
      reinitWifiFlag: json['ReinitWifiFlag']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (meshSwitch != null) {
      result['mesh_switch'] = meshSwitch == true ? '1' : '0';
    }
    if (meshRole != null) {
      result['mesh_role'] = meshRole;
    }
    if (curMode != null) {
      result['curMode'] = curMode;
    }
    if (reboot != null) {
      result['reboot'] = reboot;
    }
    if (reinitWifiFlag != null) {
      result['ReinitWifiFlag'] = reinitWifiFlag;
    }
    return result;
  }

  MeshSetting copyWith({
    bool? meshSwitch,
    String? meshRole,
    String? curMode,
    String? reboot,
    String? reinitWifiFlag,
  }) {
    return MeshSetting(
      meshSwitch: meshSwitch ?? this.meshSwitch,
      meshRole: meshRole ?? this.meshRole,
      curMode: curMode ?? this.curMode,
      reboot: reboot ?? this.reboot,
      reinitWifiFlag: reinitWifiFlag ?? this.reinitWifiFlag,
    );
  }
}

part of 'system_bloc.dart';

abstract class SystemEvent extends Equatable {
  const SystemEvent();
  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class SystemStarted extends SystemEvent {
  const SystemStarted();
}

class SystemRefreshed extends SystemEvent {
  const SystemRefreshed();
}

class SystemRebootRequested extends SystemEvent {
  const SystemRebootRequested({this.rebootType = 1});

  final int rebootType;

  @override
  List<Object?> get props {
    return <Object?>[rebootType];
  }
}

class DataSwitchApplied extends SystemEvent {
  const DataSwitchApplied(this.data);
  final DataSwitch data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RoamingApplied extends SystemEvent {
  const RoamingApplied(this.data);
  final DataRoaming data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class ApnApplied extends SystemEvent {
  const ApnApplied(this.data);
  final ApnConfig data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class PasswdChanged extends SystemEvent {
  const PasswdChanged({required this.oldPassword, required this.newPassword});
  final String oldPassword;
  final String newPassword;
  @override
  List<Object?> get props {
    return <Object?>[oldPassword, newPassword];
  }
}

class UsernameChanged extends SystemEvent {
  const UsernameChanged({required this.oldUsername, required this.newUsername});
  final String oldUsername;
  final String newUsername;
  @override
  List<Object?> get props {
    return <Object?>[oldUsername, newUsername];
  }
}

class LanguageApplied extends SystemEvent {
  const LanguageApplied(this.code);
  final String code;
  @override
  List<Object?> get props {
    return <Object?>[code];
  }
}

class DateTimeApplied extends SystemEvent {
  const DateTimeApplied(this.data);
  final DateTimeSettings data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SyncClientTimeRequested extends SystemEvent {
  const SyncClientTimeRequested();
}

class DstApplied extends SystemEvent {
  const DstApplied(this.data);
  final DstSettings data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class AdbApplied extends SystemEvent {
  const AdbApplied(this.enabled);
  final bool enabled;
  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class ModemLogApplied extends SystemEvent {
  const ModemLogApplied(this.data);
  final ModemLogSwitch data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SysServiceApplied extends SystemEvent {
  const SysServiceApplied(this.enabled);
  final bool enabled;
  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class SshApplied extends SystemEvent {
  const SshApplied(this.enabled);
  final bool enabled;
  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class CommLogApplied extends SystemEvent {
  const CommLogApplied(this.data);
  final CommLogBackup data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class UnormalRebootApplied extends SystemEvent {
  const UnormalRebootApplied(this.enabled);
  final bool enabled;
  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class Tr069LogApplied extends SystemEvent {
  const Tr069LogApplied(this.enabled);
  final bool enabled;
  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class RestoreFactoryRequested extends SystemEvent {
  const RestoreFactoryRequested();
}

class SfpApplied extends SystemEvent {
  const SfpApplied(this.value);
  final String value;
  @override
  List<Object?> get props {
    return <Object?>[value];
  }
}

class LightsOutApplied extends SystemEvent {
  const LightsOutApplied(this.data);
  final LightsOut data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class WifiScheduleApplied extends SystemEvent {
  const WifiScheduleApplied(this.data);
  final WifiSchedule data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RestartTimerApplied extends SystemEvent {
  const RestartTimerApplied(this.data);
  final RestartTimer data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class LogInfoApplied extends SystemEvent {
  const LogInfoApplied(this.data);
  final LogInfo data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SysLogRequested extends SystemEvent {
  const SysLogRequested();
}

class PingRunRequested extends SystemEvent {
  const PingRunRequested({
    required this.url,
    required this.times,
    this.cycle = false,
  });
  final String url;
  final String times;
  final bool cycle;
  @override
  List<Object?> get props {
    return <Object?>[url, times, cycle];
  }
}

class PingResultCleared extends SystemEvent {
  const PingResultCleared();
}

class TraceResultCleared extends SystemEvent {
  const TraceResultCleared();
}

class SysLogClearRequested extends SystemEvent {
  const SysLogClearRequested();
}

class LogExportRequested extends SystemEvent {
  const LogExportRequested({required this.hwSecurity});
  final bool hwSecurity;
  @override
  List<Object?> get props {
    return <Object?>[hwSecurity];
  }
}

class ConfigExportRequested extends SystemEvent {
  const ConfigExportRequested();
}

class ConfigImportRequested extends SystemEvent {
  const ConfigImportRequested({required this.path, required this.name});
  final String path;
  final String name;
  @override
  List<Object?> get props {
    return <Object?>[path, name];
  }
}

class DetectionRequested extends SystemEvent {
  const DetectionRequested();
}

class UpgradeNowRequested extends SystemEvent {
  const UpgradeNowRequested();
}

class FirmwareUploadRequested extends SystemEvent {
  const FirmwareUploadRequested({required this.path, required this.name});
  final String path;
  final String name;
  @override
  List<Object?> get props {
    return <Object?>[path, name];
  }
}

class ConfigUpdateRequested extends SystemEvent {
  const ConfigUpdateRequested({required this.path, required this.name});
  final String path;
  final String name;
  @override
  List<Object?> get props {
    return <Object?>[path, name];
  }
}

class PingStopRequested extends SystemEvent {
  const PingStopRequested();
}

class TraceRunRequested extends SystemEvent {
  const TraceRunRequested({required this.url, required this.port});
  final String url;
  final String port;
  @override
  List<Object?> get props {
    return <Object?>[url, port];
  }
}

class TraceStopRequested extends SystemEvent {
  const TraceStopRequested();
}

class TcpdumpStartRequested extends SystemEvent {
  const TcpdumpStartRequested(this.iface);
  final String iface;
  @override
  List<Object?> get props {
    return <Object?>[iface];
  }
}

class TcpdumpStopRequested extends SystemEvent {
  const TcpdumpStopRequested();
}

class TcpdumpStatusRequested extends SystemEvent {
  const TcpdumpStatusRequested(this.iface);
  final String iface;
  @override
  List<Object?> get props {
    return <Object?>[iface];
  }
}

class RemoteCaptureApplied extends SystemEvent {
  const RemoteCaptureApplied(this.data);
  final RemoteCapture data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SelfCheckRunRequested extends SystemEvent {
  const SelfCheckRunRequested();
}

class AutoUpgradeApplied extends SystemEvent {
  const AutoUpgradeApplied(this.data);
  final AutoUpgrade data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class FotaApplied extends SystemEvent {
  const FotaApplied(this.data);
  final Fota data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MultiApnApplied extends SystemEvent {
  const MultiApnApplied(this.data);
  final MultiApn data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MainApnMoveRequested extends SystemEvent {
  const MainApnMoveRequested(this.oldApnName);
  final String oldApnName;
  @override
  List<Object?> get props {
    return <Object?>[oldApnName];
  }
}

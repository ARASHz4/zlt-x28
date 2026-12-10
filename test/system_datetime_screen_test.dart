import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/date_time_settings.dart';
import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/device_version_info.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/adb_switch.dart';
import 'package:zlt_x28/models/apn_info_process.dart';
import 'package:zlt_x28/models/auto_upgrade.dart';
import 'package:zlt_x28/models/comm_log_backup.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/dst_settings.dart';
import 'package:zlt_x28/models/endc_info.dart';
import 'package:zlt_x28/models/fota.dart';
import 'package:zlt_x28/models/lights_out.dart';
import 'package:zlt_x28/models/log_info.dart';
import 'package:zlt_x28/models/lte_calibration.dart';
import 'package:zlt_x28/models/modem_log_switch.dart';
import 'package:zlt_x28/models/mount_info.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/nr_calibration.dart';
import 'package:zlt_x28/models/remote_capture.dart';
import 'package:zlt_x28/models/restart_timer.dart';
import 'package:zlt_x28/models/self_check.dart';
import 'package:zlt_x28/models/sfp_ipa.dart';
import 'package:zlt_x28/models/ssh_settings.dart';
import 'package:zlt_x28/models/sys_service.dart';
import 'package:zlt_x28/models/tr069_log_switch.dart';
import 'package:zlt_x28/models/unormal_reboot.dart';
import 'package:zlt_x28/models/wcdma_calibration.dart';
import 'package:zlt_x28/models/wifi_schedule.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/views/system/screens/system_datetime_screen.dart';

class _FakeSystemApi extends SystemApi {
  _FakeSystemApi(super.client);

  DateTimeSettings? applied;

  @override
  Future<HttpResponse<DateTimeSettings?>> getDateTime() async {
    return HttpSuccess<DateTimeSettings?>(
      const DateTimeSettings(
        systime: '2026-12-10 13:51:15',
        timezone: 'UTC-4',
        timeServer: 'cn.pool.ntp.org',
        ntpSwitch: true,
      ),
    );
  }

  @override
  Future<HttpResponse<DstSettings?>> getDstSettings() async {
    return HttpFailure<DstSettings?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<AdbSwitch?>> getAdbSwitch() async {
    return HttpFailure<AdbSwitch?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<ModemLogSwitch?>> getModemLogSwitch() async {
    return HttpFailure<ModemLogSwitch?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<SysService?>> getSysService() async {
    return HttpFailure<SysService?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<SshSettings?>> getSshSettings() async {
    return HttpFailure<SshSettings?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<CommLogBackup?>> getCommLogBackup() async {
    return HttpFailure<CommLogBackup?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<UnormalReboot?>> getUnormalReboot() async {
    return HttpFailure<UnormalReboot?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<Tr069LogSwitch?>> getTr069LogSwitch() async {
    return HttpFailure<Tr069LogSwitch?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<SfpIpa?>> getSfpIpa() async {
    return HttpFailure<SfpIpa?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<LightsOut?>> getLightsOut() async {
    return HttpFailure<LightsOut?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<WifiSchedule?>> getWifiSchedule() async {
    return HttpFailure<WifiSchedule?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<RestartTimer?>> getRestartTimer() async {
    return HttpFailure<RestartTimer?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<LogInfo?>> getLogInfo() async {
    return HttpFailure<LogInfo?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<RemoteCapture?>> getRemoteCapture() async {
    return HttpFailure<RemoteCapture?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<SelfCheck?>> getSelfCheck() async {
    return HttpFailure<SelfCheck?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<AutoUpgrade?>> getAutoUpgrade() async {
    return HttpFailure<AutoUpgrade?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<DetectionVersion?>> getDetectionVersion() async {
    return HttpFailure<DetectionVersion?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<Fota?>> getFota() async {
    return HttpFailure<Fota?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<LteCalibration?>> getLteCalibration() async {
    return HttpFailure<LteCalibration?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<NrCalibration?>> getNrCalibration() async {
    return HttpFailure<NrCalibration?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<WcdmaCalibration?>> getWcdmaCalibration() async {
    return HttpFailure<WcdmaCalibration?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<EndcInfo?>> getEndcInfo() async {
    return HttpFailure<EndcInfo?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<MountInfo?>> getMountInfo() async {
    return HttpFailure<MountInfo?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<CommandResult?>> getSysLog() async {
    return HttpFailure<CommandResult?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<MultiApn?>> getMultiApn() async {
    return HttpFailure<MultiApn?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpResponse<ApnInfoProcess?>> getApnInfoProcess() async {
    return HttpFailure<ApnInfoProcess?>(
      const HttpError(statusCode: 1000, message: 'fake'),
    );
  }

  @override
  Future<HttpError?> setDateTime({required DateTimeSettings data}) async {
    applied = data;
    return null;
  }
}

class _FakeDeviceApi extends DeviceApi {
  _FakeDeviceApi(super.client);

  @override
  Future<HttpResponse<SysInfo?>> getSysInfo() async {
    return HttpSuccess<SysInfo?>(const SysInfo());
  }

  @override
  Future<HttpResponse<DeviceInfo?>> getDeviceInfo() async {
    return HttpSuccess<DeviceInfo?>(const DeviceInfo());
  }

  @override
  Future<HttpResponse<DeviceVersionInfo?>> getDeviceVersionInfo() async {
    return HttpSuccess<DeviceVersionInfo?>(const DeviceVersionInfo());
  }
}

class _FakeNetworkApi extends NetworkApi {
  _FakeNetworkApi(super.client);

  @override
  Future<HttpResponse<DataSwitch?>> getDataSwitch() async {
    return HttpSuccess<DataSwitch?>(const DataSwitch());
  }

  @override
  Future<HttpResponse<DataRoaming?>> getDataRoaming() async {
    return HttpSuccess<DataRoaming?>(const DataRoaming());
  }

  @override
  Future<HttpResponse<ApnConfig?>> getApnConfig() async {
    return HttpSuccess<ApnConfig?>(const ApnConfig(<String, dynamic>{}));
  }
}

void main() {
  late Directory dir;
  setUp(() async {
    dir = Directory.systemTemp.createTempSync('zlt_datetime_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');
  });
  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  testWidgets('date/time pickers and timezone dropdown work', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final client = BaseHttpClient(host: '127.0.0.1');
    final api = _FakeSystemApi(client);
    final bloc = SystemBloc(
      deviceApi: _FakeDeviceApi(client),
      networkApi: _FakeNetworkApi(client),
      systemApi: api,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BlocProvider<SystemBloc>.value(
            value: bloc,
            child: const SystemDatetimeScreen(),
          ),
        ),
      ),
    );
    bloc.add(const SystemStarted());
    await tester.pumpAndSettle(const Duration(seconds: 10));
    expect(tester.takeException(), isNull);

    // Seeded from the router systime/timezone.
    expect(find.text('2026-12-10 13:51:15'), findsOneWidget);
    expect(find.text('GMT +4'), findsOneWidget);

    // Timezone dropdown opens with GMT entries.
    await tester.tap(find.text('GMT +4'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(find.text('GMT +3:30'), findsOneWidget);
    await tester.tap(find.text('GMT +3:30').last);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(find.text('GMT +3:30'), findsOneWidget);

    // Date picker opens and confirming keeps the dialog flow working.
    await tester.tap(find.text('2026-12-10'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(find.byType(CalendarDatePicker), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // Time picker opens.
    await tester.tap(find.text('13:51:15'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(find.byType(TimePickerDialog), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);

    // Apply sends the picked values with the panel datetime format.
    await tester.ensureVisible(find.text('Apply Settings').first);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.text('Apply Settings').first);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(api.applied, isNotNull);
    expect(api.applied?.timezone, 'UTC-3:30');
    expect(api.applied?.systime, startsWith('2026-12-10 13:51:'));
    expect(api.applied?.datetime, '121013512026');
    expect(api.applied?.ntpSwitch, isTrue);
    expect(api.applied?.timeServer, 'cn.pool.ntp.org');

    bloc.close();
  });
}

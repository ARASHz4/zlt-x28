import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/models/dashboard_info.dart';
import 'package:zlt_x28/models/multi_wan_info.dart';
import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_config.dart';

part 'overview_event.dart';
part 'overview_state.dart';

class OverviewBloc extends Bloc<OverviewEvent, OverviewState> {
  OverviewBloc({
    required this._deviceApi,
    required this._networkApi,
    required this._wifiApi,
  }) : super(const OverviewState.initial()) {
    on<OverviewStarted>(_onStarted);
    on<OverviewRefreshed>(_onStarted);
    on<OverviewDialToggled>(_onDialToggled);
  }

  final DeviceApi _deviceApi;
  final NetworkApi _networkApi;
  final WifiApi _wifiApi;

  Future<void> _onStarted(
    OverviewEvent event,
    Emitter<OverviewState> emit,
  ) async {
    emit(state.copyWith(loading: true, clearError: true));
    final sysRes = await _deviceApi.getSysStatus();
    final devRes = await _deviceApi.getDeviceInfo();
    final wanRes = await _networkApi.getWanInfo();
    final wifi24Res = await _wifiApi.getWifiInfo();
    final wifi5Res = await _wifiApi.getWifi5gInfo();
    final dashboardRes = await _deviceApi.getDashboardInfo();
    final multiWanRes = await _networkApi.getMultiWanInfo();
    final multiWiredRes = await _networkApi.getMultiWiredWanInfo();
    final wireless24Res = await _wifiApi.getWirelessConfig(
      subcmd: 0,
      advance: true,
    );
    final wireless5gRes = await _wifiApi.getWireless5gConfig(
      subcmd: 0,
      advance: true,
    );
    final clients24Res = await _wifiApi.getWifiClients24();
    final clients5gRes = await _wifiApi.getWifiClients5g();

    String? firstError;
    if (sysRes.isFailure) {
      firstError = sysRes.error?.displayMessage();
    } else if (dashboardRes.isFailure) {
      firstError = dashboardRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        errorMessage: firstError,
        clearError: firstError == null,
        sysStatus: sysRes.data ?? const SysStatus(),
        deviceInfo: devRes.data ?? const DeviceInfo(),
        wanInfo: wanRes.data ?? const WanInfo(),
        wifi24: wifi24Res.data ?? const WifiInfo(),
        wifi5: wifi5Res.data ?? const WifiInfo(),
        dashboard: dashboardRes.data ?? const DashboardInfo(),
        multiWan: multiWanRes.data?.entries ?? const <MultiWanEntry>[],
        multiWired: multiWiredRes.data?.entries ?? const <MultiWiredEntry>[],
        wireless24: wireless24Res.data ?? const WirelessConfig(),
        wireless5g: wireless5gRes.data ?? const Wireless5gConfig(),
        clients24Count: clients24Res.data?.entries.length ?? 0,
        clients5gCount: clients5gRes.data?.entries.length ?? 0,
        actionLoading: false,
        lastUpdated: DateTime.now(),
      ),
    );
  }

  Future<void> _onDialToggled(
    OverviewDialToggled event,
    Emitter<OverviewState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setAutoDial(
      dialMode: event.connect ? '1' : '0',
    );
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: event.connect ? 'dial_connected' : 'dial_disconnected',
        clearError: true,
      ),
    );
    add(const OverviewRefreshed());
  }
}

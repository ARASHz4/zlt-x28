import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/models/device_info.dart';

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
  }

  final DeviceApi _deviceApi;
  final NetworkApi _networkApi;
  final WifiApi _wifiApi;

  Map<String, dynamic> _normalizeWan(Map<String, dynamic> raw) {
    final result = Map<String, dynamic>.from(raw);
    final dns = result['wan_dns']?.toString() ?? '';
    if ((result['wan_dns1']?.toString() ?? '').isEmpty && dns.isNotEmpty) {
      result['wan_dns1'] = dns;
    }
    return result;
  }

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

    String? firstError;
    if (sysRes.isFailure) {
      firstError = sysRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        errorMessage: firstError,
        clearError: firstError == null,
        sysStatus: sysRes.data ?? const SysStatus(),
        deviceInfo: devRes.data ?? const DeviceInfo(),
        wanInfo: _normalizeWan(
          wanRes.data?.toJson() ?? const <String, dynamic>{},
        ),
        wifi24: wifi24Res.data?.toJson() ?? const <String, dynamic>{},
        wifi5: wifi5Res.data?.toJson() ?? const <String, dynamic>{},
        lastUpdated: DateTime.now(),
      ),
    );
  }
}

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/system_api.dart';

part 'system_event.dart';
part 'system_state.dart';

class SystemBloc extends Bloc<SystemEvent, SystemState> {
  SystemBloc({
    required this._deviceApi,
    required this._networkApi,
    required this._systemApi,
  }) : super(const SystemState.initial()) {
    on<SystemStarted>(_onLoad);
    on<SystemRefreshed>(_onLoad);
    on<SystemRebootRequested>(_onReboot);
    on<DataSwitchApplied>(_onDataSwitch);
    on<RoamingApplied>(_onRoaming);
    on<ApnApplied>(_onApn);
  }

  final DeviceApi _deviceApi;
  final NetworkApi _networkApi;
  final SystemApi _systemApi;

  Future<void> _onLoad(SystemEvent event, Emitter<SystemState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final sys = await _deviceApi.getSysInfo();
    final dev = await _deviceApi.getDeviceInfo();
    final ver = await _deviceApi.getDeviceVersionInfo();
    final data = await _networkApi.getDataSwitch();
    final roam = await _networkApi.getDataRoaming();
    final apn = await _networkApi.getApnConfig();

    String? err;
    if (sys.isFailure) {
      err = sys.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        errorMessage: err,
        clearError: err == null,
        sysInfo: sys.data?.toJson() ?? const <String, dynamic>{},
        deviceInfo: dev.data?.toJson() ?? const <String, dynamic>{},
        versionInfo: ver.data?.toJson() ?? const <String, dynamic>{},
        dataSwitch: data.data?.toJson() ?? const <String, dynamic>{},
        roaming: roam.data?.toJson() ?? const <String, dynamic>{},
        apn: apn.data?.toJson() ?? const <String, dynamic>{},
      ),
    );
  }

  Future<void> _onReboot(
    SystemRebootRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.rebootDevice();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'reboot'));
  }

  Future<void> _onDataSwitch(
    DataSwitchApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setDataSwitch(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'data_switch'));
    add(const SystemRefreshed());
  }

  Future<void> _onRoaming(
    RoamingApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setDataRoaming(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'roaming'));
    add(const SystemRefreshed());
  }

  Future<void> _onApn(ApnApplied event, Emitter<SystemState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setApnConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'apn'));
    add(const SystemRefreshed());
  }
}

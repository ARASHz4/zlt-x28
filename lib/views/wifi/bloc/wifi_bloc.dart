import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/wifi_api.dart';

part 'wifi_event.dart';
part 'wifi_state.dart';

class WifiBloc extends Bloc<WifiEvent, WifiState> {
  WifiBloc({required this._wifiApi}) : super(const WifiState.initial()) {
    on<WifiStarted>(_onLoad);
    on<WifiRefreshed>(_onLoad);
    on<WifiSettingsApplied>(_onApply);
  }

  final WifiApi _wifiApi;

  Future<void> _onLoad(WifiEvent event, Emitter<WifiState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final wifi24 = await _wifiApi.getWifiInfo();
    final wifi5 = await _wifiApi.getWifi5gInfo();
    final wireless = await _wifiApi.getWirelessConfig();

    String? err;
    if (wifi24.isFailure) {
      err = wifi24.error?.displayMessage();
    } else if (wifi5.isFailure) {
      err = wifi5.error?.displayMessage();
    } else if (wireless.isFailure) {
      err = wireless.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        wifi24: wifi24.data?.toJson() ?? const <String, dynamic>{},
        wifi5: wifi5.data?.toJson() ?? const <String, dynamic>{},
        wireless: wireless.data?.toJson() ?? const <String, dynamic>{},
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<void> _onApply(
    WifiSettingsApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWirelessConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'wifi_updated'));
    add(const WifiRefreshed());
  }
}

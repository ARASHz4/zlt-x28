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
    on<Wireless5gMainApplied>(_on5gMainApplied);
    on<Wireless24SlotApplied>(_on24SlotApplied);
    on<Wireless5gSlotApplied>(_on5gSlotApplied);
    on<Advance24Applied>(_onAdvance24Applied);
    on<Advance5gApplied>(_onAdvance5gApplied);
    on<TpcApplied>(_onTpcApplied);
    on<WpsSwitchApplied>(_onWpsSwitchApplied);
    on<WpsPinApplied>(_onWpsPinApplied);
    on<WpsRandomPinRequested>(_onWpsRandomPin);
    on<WpsPinCancelled>(_onWpsPinCancelled);
    on<MacFilterApplied>(_onMacFilterApplied);
  }

  final WifiApi _wifiApi;

  Map<String, dynamic> _datasMap(Map<String, dynamic>? raw) {
    if (raw == null) {
      return <String, dynamic>{'macfilter': 'close', 'maclist': <dynamic>[]};
    }
    final datas = raw['datas'];
    if (datas is Map) {
      return Map<String, dynamic>.from(datas);
    }
    return <String, dynamic>{'macfilter': 'close', 'maclist': <dynamic>[]};
  }

  Future<void> _onLoad(WifiEvent event, Emitter<WifiState> emit) async {
    emit(
      state.copyWith(
        loading: true,
        clearError: true,
        clearMessage: true,
        clearRandomPin: true,
      ),
    );
    final wifi24 = await _wifiApi.getWifiInfo();
    final wifi5 = await _wifiApi.getWifi5gInfo();
    final wireless = await _wifiApi.getWirelessConfig();
    final wifi5gMain = await _wifiApi.getWireless5gConfig(subcmd: 0);
    String? slotError;
    final slots24 = <Map<String, dynamic>>[];
    for (final subcmd in <int>[1, 2, 3]) {
      final res = await _wifiApi.getWirelessConfig(subcmd: subcmd);
      if (res.isFailure && slotError == null) {
        slotError = res.error?.displayMessage();
      }
      slots24.add(res.data?.toJson() ?? const <String, dynamic>{});
    }
    final slots5g = <Map<String, dynamic>>[];
    for (final subcmd in <int>[1, 2, 3]) {
      final res = await _wifiApi.getWireless5gConfig(subcmd: subcmd);
      if (res.isFailure && slotError == null) {
        slotError = res.error?.displayMessage();
      }
      slots5g.add(res.data?.toJson() ?? const <String, dynamic>{});
    }
    final advance24 = await _wifiApi.getWirelessAdvance();
    final advance5g = await _wifiApi.getWireless5gAdvance();
    final tpc = await _wifiApi.getWlan5gTpc();
    final wps = await _wifiApi.getWpsConfig(subcmd: 0);
    final mac24 = await _wifiApi.getMacFilter(subcmd: '1');
    final mac5 = await _wifiApi.getMacFilter(subcmd: '0');

    String? err;
    if (wifi24.isFailure) {
      err = wifi24.error?.displayMessage();
    } else if (wifi5.isFailure) {
      err = wifi5.error?.displayMessage();
    } else if (wireless.isFailure) {
      err = wireless.error?.displayMessage();
    } else if (wifi5gMain.isFailure) {
      err = wifi5gMain.error?.displayMessage();
    } else if (advance24.isFailure) {
      err = advance24.error?.displayMessage();
    } else if (advance5g.isFailure) {
      err = advance5g.error?.displayMessage();
    } else if (tpc.isFailure) {
      err = tpc.error?.displayMessage();
    } else if (wps.isFailure) {
      err = wps.error?.displayMessage();
    } else if (mac24.isFailure) {
      err = mac24.error?.displayMessage();
    } else if (mac5.isFailure) {
      err = mac5.error?.displayMessage();
    } else if (slotError != null) {
      err = slotError;
    }

    emit(
      state.copyWith(
        loading: false,
        wifi24: wifi24.data?.toJson() ?? const <String, dynamic>{},
        wifi5: wifi5.data?.toJson() ?? const <String, dynamic>{},
        wireless: wireless.data?.toJson() ?? const <String, dynamic>{},
        wifi5gMain: wifi5gMain.data?.toJson() ?? const <String, dynamic>{},
        wifi24Slots: slots24,
        wifi5gSlots: slots5g,
        advance24: advance24.data?.toJson() ?? const <String, dynamic>{},
        advance5g: advance5g.data?.toJson() ?? const <String, dynamic>{},
        tpcSwitch: tpc.data?.toJson()['tpcSwitch']?.toString() ?? '0',
        wps: wps.data?.toJson() ?? const <String, dynamic>{},
        macFilter24: _datasMap(mac24.data?.toJson()),
        macFilter5g: _datasMap(mac5.data?.toJson()),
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

  Future<void> _on5gMainApplied(
    Wireless5gMainApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWireless5gConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'wifi5g_updated'),
    );
    add(const WifiRefreshed());
  }

  Future<void> _on24SlotApplied(
    Wireless24SlotApplied event,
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
    emit(state.copyWith(actionLoading: false, successMessage: 'slot_updated'));
    add(const WifiRefreshed());
  }

  Future<void> _on5gSlotApplied(
    Wireless5gSlotApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWireless5gConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'slot_updated'));
    add(const WifiRefreshed());
  }

  Future<void> _onAdvance24Applied(
    Advance24Applied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWirelessAdvance(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'advance_updated'),
    );
    add(const WifiRefreshed());
  }

  Future<void> _onAdvance5gApplied(
    Advance5gApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWireless5gAdvance(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'advance_updated'),
    );
    add(const WifiRefreshed());
  }

  Future<void> _onTpcApplied(TpcApplied event, Emitter<WifiState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWlan5gTpc(
      data: <String, dynamic>{'tpcSwitch': event.enabled ? '1' : '0'},
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
    add(const WifiRefreshed());
  }

  Future<void> _onWpsSwitchApplied(
    WpsSwitchApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWpsConfig(
      data: <String, dynamic>{
        'wlan2g_wps_switch': event.enabled ? '1' : '0',
        'subcmd': 0,
      },
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'wps_updated'));
    add(const WifiRefreshed());
  }

  Future<void> _onWpsPinApplied(
    WpsPinApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWpsPin(
      data: <String, dynamic>{'wpsPin': event.pin, 'subcmd': 0},
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'wps_pin_sent'));
    add(const WifiRefreshed());
  }

  Future<void> _onWpsRandomPin(
    WpsRandomPinRequested event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(
        actionLoading: true,
        clearError: true,
        clearMessage: true,
        clearRandomPin: true,
      ),
    );
    final res = await _wifiApi.openRandomPin();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final pin = res.data!.toJson()['random_ping']?.toString() ?? '';
    emit(
      state.copyWith(
        actionLoading: false,
        wpsRandomPin: pin,
        successMessage: pin.isEmpty ? null : 'wps_pin_generated',
        clearMessage: pin.isEmpty,
        clearError: true,
      ),
    );
  }

  Future<void> _onWpsPinCancelled(
    WpsPinCancelled event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWpsPin(data: <String, dynamic>{'subcmd': 2});
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'wps_pin_cancelled',
        clearRandomPin: true,
      ),
    );
    add(const WifiRefreshed());
  }

  Future<void> _onMacFilterApplied(
    MacFilterApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setMacFilter(
      subcmd: event.subcmd,
      datas: event.datas,
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'macfilter_updated'),
    );
    add(const WifiRefreshed());
  }
}

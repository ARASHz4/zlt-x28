import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/models/mac_filter_config.dart';
import 'package:zlt_x28/models/wifi_clients.dart';
import 'package:zlt_x28/models/wifi_init_status.dart';
import 'package:zlt_x28/models/wifi_power.dart';
import 'package:zlt_x28/models/wlan_para.dart';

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
    on<WpsPbcRequested>(_onWpsPbc);
    on<PowerApplied>(_onPowerApplied);
    on<MacFilterApplied>(_onMacFilterApplied);
  }

  final WifiApi _wifiApi;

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
    final wireless = await _wifiApi.getWirelessConfig(subcmd: 0, advance: true);
    final wifi5gMain = await _wifiApi.getWireless5gConfig(
      subcmd: 0,
      advance: true,
    );
    String? slotError;
    final slots24 = <WirelessConfig>[];
    for (final subcmd in <int>[1, 2, 3]) {
      final res = await _wifiApi.getWirelessConfig(
        subcmd: subcmd,
        advance: true,
      );
      if (res.isFailure && slotError == null) {
        slotError = res.error?.displayMessage();
      }
      slots24.add(res.data ?? const WirelessConfig());
    }
    final slots5g = <Wireless5gConfig>[];
    for (final subcmd in <int>[1, 2, 3]) {
      final res = await _wifiApi.getWireless5gConfig(
        subcmd: subcmd,
        advance: true,
      );
      if (res.isFailure && slotError == null) {
        slotError = res.error?.displayMessage();
      }
      slots5g.add(res.data ?? const Wireless5gConfig());
    }
    final advance24 = await _wifiApi.getWirelessAdvance();
    final advance5g = await _wifiApi.getWireless5gAdvance();
    final tpc = await _wifiApi.getWlan5gTpc();
    final wps = await _wifiApi.getWpsConfig();
    final mac24 = await _wifiApi.getMacFilter(subcmd: '1');
    final mac5 = await _wifiApi.getMacFilter(subcmd: '0');
    final wps5gRes = await _wifiApi.getWpsConfig(subcmd: 1);
    final clients24Res = await _wifiApi.getWifiClients24();
    final clients5gRes = await _wifiApi.getWifiClients5g();
    final powerRes = await _wifiApi.getWirelessPower();
    final initPageRes = await _wifiApi.getInitPage();
    WlanPara? wlanPara;
    try {
      final paraRes = await _wifiApi.getWlanPara();
      wlanPara = paraRes.data;
    } catch (_) {
      wlanPara = null;
    }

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
    } else if (wps5gRes.isFailure) {
      err = wps5gRes.error?.displayMessage();
    } else if (clients24Res.isFailure) {
      err = clients24Res.error?.displayMessage();
    } else if (clients5gRes.isFailure) {
      err = clients5gRes.error?.displayMessage();
    } else if (powerRes.isFailure) {
      err = powerRes.error?.displayMessage();
    } else if (initPageRes.isFailure) {
      err = initPageRes.error?.displayMessage();
    } else if (slotError != null) {
      err = slotError;
    }

    emit(
      state.copyWith(
        loading: false,
        wifi24: wifi24.data ?? const WifiInfo(),
        wifi5: wifi5.data ?? const WifiInfo(),
        wireless: wireless.data ?? const WirelessConfig(),
        wifi5gMain: wifi5gMain.data ?? const Wireless5gConfig(),
        wifi24Slots: slots24,
        wifi5gSlots: slots5g,
        advance24: advance24.data ?? const WirelessAdvance(),
        advance5g: advance5g.data ?? const Wireless5gAdvance(),
        tpcSwitch: tpc.data?.tpcSwitch ?? '0',
        wps: wps.data ?? const WpsConfig(),
        macFilter24: mac24.data ?? const MacFilterConfig(),
        macFilter5g: mac5.data ?? const MacFilterConfig(),
        wps5g: wps5gRes.data ?? const WpsConfig(),
        clients24: clients24Res.data?.entries ?? const <ConnectedClient>[],
        clients5g: clients5gRes.data?.entries ?? const <ConnectedClient>[],
        wifiPower: powerRes.data ?? const WifiPower(),
        initPage: initPageRes.data ?? const InitPage(),
        wlanPara: wlanPara,
        wpsWaiting: false,
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<bool> _wifiReady(Emitter<WifiState> emit) async {
    final res = await _wifiApi.getWifiInitStatus();
    if (res.isFailure || res.data?.wifiStatus?.trim() != '1') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Wi-Fi is not ready',
        ),
      );
      return false;
    }
    return true;
  }

  Future<void> _onApply(
    WifiSettingsApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWirelessConfig(data: event.data);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWireless5gConfig(data: event.data, subcmd: 0);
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWirelessConfig(
      data: event.data,
      subcmd: event.subcmd,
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWireless5gConfig(
      data: event.data,
      subcmd: event.subcmd,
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWirelessAdvance(data: event.data);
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWireless5gAdvance(data: event.data);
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
      state.copyWith(actionLoading: false, successMessage: 'advance_updated'),
    );
    add(const WifiRefreshed());
  }

  Future<void> _onTpcApplied(TpcApplied event, Emitter<WifiState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWlan5gTpc(enabled: event.enabled);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWpsConfig(
      data: event.is5g
          ? WpsConfig(wlan5gWpsSwitch: event.enabled ? '1' : '0')
          : WpsConfig(wlan2gWpsSwitch: event.enabled ? '1' : '0'),
      subcmd: event.is5g ? 1 : 0,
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
      pin: event.pin,
      subcmd: event.is5g ? 1 : 0,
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
        wpsWaiting: false,
      ),
    );
    final res = await _wifiApi.openRandomPin(is5g: event.is5g);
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
        wpsWaiting: pin.isNotEmpty,
        successMessage: pin.isEmpty ? null : 'wps_pin_generated',
        clearMessage: pin.isEmpty,
        clearError: true,
      ),
    );
    if (pin.isEmpty) {
      return;
    }
    // Poll the WPS success flag (cmd 325) like the panel countdown.
    for (var i = 0; i < 60; i++) {
      await Future<void>.delayed(const Duration(seconds: 2));
      final poll = await _wifiApi.getWpsSuccessState();
      if (poll.isFailure) {
        continue;
      }
      if (poll.data?.state?.trim() == '1') {
        await _wifiApi.clearWpsSuccessState();
        emit(
          state.copyWith(
            wpsWaiting: false,
            clearRandomPin: true,
            successMessage: 'wps_connected',
            clearError: true,
          ),
        );
        return;
      }
    }
    emit(state.copyWith(wpsWaiting: false));
  }

  Future<void> _onWpsPbc(WpsPbcRequested event, Emitter<WifiState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _wifiApi.setWpsPin(subcmd: event.is5g ? 3 : 2);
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
        successMessage: 'wps_pbc_done',
        clearError: true,
      ),
    );
  }

  Future<void> _onPowerApplied(
    PowerApplied event,
    Emitter<WifiState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setWirelessPower(value: event.value);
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
        successMessage: 'power_updated',
        clearError: true,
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
    if (!await _wifiReady(emit)) {
      return;
    }
    final res = await _wifiApi.setMacFilter(
      subcmd: event.subcmd,
      data: event.data,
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
      state.copyWith(actionLoading: false, successMessage: 'macfilter_updated'),
    );
    add(const WifiRefreshed());
  }
}

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/radio_api.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/cell_lock_5g.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/phy_cell_lock.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/modem_pin_request.dart';

part 'radio_event.dart';
part 'radio_state.dart';

class RadioBloc extends Bloc<RadioEvent, RadioState> {
  RadioBloc({required this._radioApi}) : super(const RadioState.initial()) {
    on<RadioStarted>(_onLoad);
    on<RadioRefreshed>(_onLoad);
    on<RadioModeApplied>(_onApplyMode);
    on<RadioBandLockApplied>(_onApplyBand);
    on<RadioCellLockApplied>(_onApplyCellLock);
    on<RadioCellLock5gApplied>(_onApplyCellLock5g);
    on<RadioScanRequested>(_onScan);
    on<RadioOperatorSelected>(_onOperator);
    on<RadioAtCommandSent>(_onAt);
    on<PlmnScanRequested>(_onPlmnScan);
    on<PlmnSelected>(_onPlmnSelected);
    on<PlmnLockApplied>(_onPlmnLockApplied);
    on<SimPinApplied>(_onSimPinApplied);
    on<CardTypeApplied>(_onCardTypeApplied);
    on<AtResultCleared>(_onAtCleared);
    on<UnlockSimApplied>(_onUnlockSimApplied);
    on<RescanRequested>(_onRescanRequested);
  }

  final RadioApi _radioApi;

  Future<void> _onLoad(RadioEvent event, Emitter<RadioState> emit) async {
    emit(
      state.copyWith(
        loading: true,
        clearError: true,
        clearMessage: true,
        clearScanResult: true,
      ),
    );
    final signalRes = await _radioApi.getNetworkSignal();
    final modeRes = await _radioApi.getNetworkMode();
    final bandRes = await _radioApi.getBandLock();
    final cellsRes = await _radioApi.getNeighborCells();
    final cellLockRes = await _radioApi.getCellLock();
    final plmnScanRes = await _radioApi.getPlmnScanList();
    final plmnLockRes = await _radioApi.getPlmnLock();
    final simStatusRes = await _radioApi.getSimStatus();
    final unlockSimRes = await _radioApi.getUnlockSim();
    final cardTypeRes = await _radioApi.getCardType();

    String? err;
    if (signalRes.isFailure) {
      err = signalRes.error?.displayMessage();
    } else if (modeRes.isFailure) {
      err = modeRes.error?.displayMessage();
    } else if (bandRes.isFailure) {
      err = bandRes.error?.displayMessage();
    } else if (cellsRes.isFailure) {
      err = cellsRes.error?.displayMessage();
    } else if (cellLockRes.isFailure) {
      err = cellLockRes.error?.displayMessage();
    } else if (plmnScanRes.isFailure) {
      err = plmnScanRes.error?.displayMessage();
    } else if (plmnLockRes.isFailure) {
      err = plmnLockRes.error?.displayMessage();
    } else if (simStatusRes.isFailure) {
      err = simStatusRes.error?.displayMessage();
    } else if (unlockSimRes.isFailure) {
      err = unlockSimRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        errorMessage: err,
        clearError: err == null,
        signal: signalRes.data ?? const NetworkSignal(),
        mode: modeRes.data ?? const NetworkMode(),
        band: bandRes.data ?? const BandLock(),
        cells: cellsRes.data ?? const NeighborCell(),
        phyCellLock: cellLockRes.data ?? const PhyCellLock(),
        plmnEntries: plmnScanRes.data?.entries ?? const <PlmnEntry>[],
        plmnLock: plmnLockRes.data ?? const PlmnLock(),
        simStatus: simStatusRes.data ?? const SimStatus(),
        unlockSim: unlockSimRes.data ?? const UnlockSim(),
        currentCardType: cardTypeRes.data?.currentCardType,
      ),
    );
  }

  Future<void> _onApplyMode(
    RadioModeApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setNetworkMode(networkMode: event.mode);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'mode_updated'));
    add(const RadioRefreshed());
  }

  Future<void> _onApplyBand(
    RadioBandLockApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setBandLock(
      band4gEnabled: event.band4gEnabled,
      lock4gBand: event.lock4gBand,
      band5gEnabled: event.band5gEnabled,
      lock5gBand: event.lock5gBand,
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
    emit(state.copyWith(actionLoading: false, successMessage: 'band_updated'));
    add(const RadioRefreshed());
  }

  Future<void> _onApplyCellLock(
    RadioCellLockApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setCellLock(data: event.data);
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
      state.copyWith(actionLoading: false, successMessage: 'cell_lock_updated'),
    );
    add(const RadioRefreshed());
  }

  Future<void> _onApplyCellLock5g(
    RadioCellLock5gApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setCellLock5g(data: event.data);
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
      state.copyWith(actionLoading: false, successMessage: 'cell_lock_updated'),
    );
    add(const RadioRefreshed());
  }

  Future<void> _onScan(
    RadioScanRequested event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(
        actionLoading: true,
        clearError: true,
        clearMessage: true,
        clearScanResult: true,
      ),
    );
    final res = await _radioApi.scanNeighborCells(scanAll: event.scanAll);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    // No refresh here: the scan only fills the results list, the user's
    // selected-cell edits stay untouched (like the web panel).
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'scan_requested',
        scanResult: res.data,
      ),
    );
  }

  Future<void> _onOperator(
    RadioOperatorSelected event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.selectOperator(plmn: event.plmn);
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
        successMessage: 'operator_selected',
        operatorResult: res.data,
      ),
    );
  }

  Future<void> _onAt(RadioAtCommandSent event, Emitter<RadioState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.sendAtCommand(atCommand: event.command);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
          atResult: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        atResult: res.data?.toJson().toString() ?? '',
        atResultMap: res.data,
        clearError: true,
      ),
    );
  }

  Future<void> _onPlmnScan(
    PlmnScanRequested event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.scanPlmn();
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
        plmnEntries: res.data!.entries,
        successMessage: 'plmn_scanned',
        clearError: true,
      ),
    );
  }

  Future<void> _onPlmnSelected(
    PlmnSelected event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.selectOperator(
      plmn: event.plmn,
      act: event.act,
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
      state.copyWith(
        actionLoading: false,
        successMessage: 'operator_selected',
        operatorResult: res.data,
      ),
    );
    add(const PlmnScanRequested());
  }

  Future<void> _onPlmnLockApplied(
    PlmnLockApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setPlmnLock(
      data: PlmnLock(
        lockPlmn: event.enabled ? '1' : '0',
        lockPlmnList: event.entries.join(','),
      ),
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
      state.copyWith(actionLoading: false, successMessage: 'plmn_lock_updated'),
    );
    add(const RadioRefreshed());
  }

  Future<void> _onCardTypeApplied(
    CardTypeApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setCardType(value: event.value);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final flag = res.data?.raw['flag']?.toString() ?? '';
    if (flag != '1') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: 'Card type change failed',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'card_type_updated',
        clearError: true,
      ),
    );
    add(const RadioRefreshed());
  }

  void _onAtCleared(AtResultCleared event, Emitter<RadioState> emit) {
    emit(state.copyWith(atResult: '', clearAtResultMap: true));
  }

  Future<void> _onSimPinApplied(
    SimPinApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.sendModemPin(data: event.data);
    if (res != null) {
      // Refresh remaining attempts like the panel does after a failure.
      final fresh = await _radioApi.getSimStatus();
      emit(
        state.copyWith(
          actionLoading: false,
          simStatus: fresh.data ?? state.simStatus,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'sim_pin_done'));
    add(const RadioRefreshed());
  }

  Future<void> _onUnlockSimApplied(
    UnlockSimApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.unlockSim(code: event.code);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'unlock_done'));
    add(const RadioRefreshed());
  }

  Future<void> _onRescanRequested(
    RescanRequested event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.rescanNetwork();
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'rescan_done'));
    add(const RadioRefreshed());
  }
}

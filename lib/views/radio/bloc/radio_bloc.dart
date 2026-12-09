import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/radio_api.dart';
import 'package:zlt_x28/models/plmn_scan_response.dart';

part 'radio_event.dart';
part 'radio_state.dart';

class RadioBloc extends Bloc<RadioEvent, RadioState> {
  RadioBloc({required this._radioApi}) : super(const RadioState.initial()) {
    on<RadioStarted>(_onLoad);
    on<RadioRefreshed>(_onLoad);
    on<RadioModeApplied>(_onApplyMode);
    on<RadioBandLockApplied>(_onApplyBand);
    on<RadioCellLockApplied>(_onApplyCellLock);
    on<RadioScanRequested>(_onScan);
    on<RadioOperatorSelected>(_onOperator);
    on<RadioAtCommandSent>(_onAt);
    on<PlmnScanRequested>(_onPlmnScan);
    on<PlmnSelected>(_onPlmnSelected);
    on<PlmnLockApplied>(_onPlmnLockApplied);
    on<SimPinApplied>(_onSimPinApplied);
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
        signal: signalRes.data?.toJson() ?? const <String, dynamic>{},
        mode: modeRes.data?.toJson() ?? const <String, dynamic>{},
        band: bandRes.data?.toJson() ?? const <String, dynamic>{},
        cells: cellsRes.data?.toJson() ?? const <String, dynamic>{},
        cellLock: cellLockRes.data?.toJson() ?? const <String, dynamic>{},
        plmnEntries: plmnScanRes.data?.entries ?? const <PlmnEntry>[],
        plmnLock: plmnLockRes.data?.toJson() ?? const <String, dynamic>{},
        simStatus: simStatusRes.data?.toJson() ?? const <String, dynamic>{},
        unlockSim: unlockSimRes.data?.toJson() ?? const <String, dynamic>{},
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
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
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
    final res = await _radioApi.setBandLock(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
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
    final res = await _radioApi.scanNeighborCells();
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
        successMessage: 'scan_requested',
        scanResult: res.data!.toJson(),
      ),
    );
    add(const RadioRefreshed());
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
        operatorResult: res.data!.toJson(),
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
        atResult: res.data!.toJson().toString(),
        atResultMap: res.data!.toJson(),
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
        operatorResult: res.data!.toJson(),
      ),
    );
    add(const RadioRefreshed());
  }

  Future<void> _onPlmnLockApplied(
    PlmnLockApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.setPlmnLock(
      data: <String, dynamic>{
        'lockPlmn': event.enabled ? '1' : '0',
        'lockPlmnList': event.entries.join(','),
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
    emit(
      state.copyWith(actionLoading: false, successMessage: 'plmn_lock_updated'),
    );
    add(const RadioRefreshed());
  }

  Future<void> _onSimPinApplied(
    SimPinApplied event,
    Emitter<RadioState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _radioApi.sendModemPin(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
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
    final res = await _radioApi.unlockSim(
      data: <String, dynamic>{'unlock_nck_code': event.code},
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
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'rescan_done'));
    add(const RadioRefreshed());
  }
}

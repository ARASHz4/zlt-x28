part of 'radio_bloc.dart';

class RadioState extends Equatable {
  const RadioState({
    required this.loading,
    required this.actionLoading,
    required this.signal,
    required this.mode,
    required this.band,
    required this.cells,
    required this.cellLock,
    required this.atResult,
    required this.plmnEntries,
    required this.plmnLock,
    required this.simStatus,
    required this.unlockSim,
    this.atResultMap,
    this.scanResult,
    this.operatorResult,
    this.errorMessage,
    this.successMessage,
  });

  const RadioState.initial()
    : loading = true,
      actionLoading = false,
      signal = const NetworkSignal(),
      mode = const NetworkMode(),
      band = const BandLock(),
      cells = const NeighborCell(),
      cellLock = const CellLock(),
      atResult = '',
      plmnEntries = const <PlmnEntry>[],
      plmnLock = const PlmnLock(),
      simStatus = const SimStatus(),
      unlockSim = const UnlockSim(),
      atResultMap = null,
      scanResult = null,
      operatorResult = null,
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final NetworkSignal signal;
  final NetworkMode mode;
  final BandLock band;
  final NeighborCell cells;
  final CellLock cellLock;
  final String atResult;
  final List<PlmnEntry> plmnEntries;
  final PlmnLock plmnLock;
  final SimStatus simStatus;
  final UnlockSim unlockSim;
  final Map<String, dynamic>? atResultMap;
  final Map<String, dynamic>? scanResult;
  final Map<String, dynamic>? operatorResult;
  final String? errorMessage;
  final String? successMessage;

  RadioState copyWith({
    bool? loading,
    bool? actionLoading,
    NetworkSignal? signal,
    NetworkMode? mode,
    BandLock? band,
    NeighborCell? cells,
    CellLock? cellLock,
    String? atResult,
    List<PlmnEntry>? plmnEntries,
    PlmnLock? plmnLock,
    SimStatus? simStatus,
    UnlockSim? unlockSim,
    Map<String, dynamic>? atResultMap,
    Map<String, dynamic>? scanResult,
    Map<String, dynamic>? operatorResult,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
    bool clearScanResult = false,
  }) {
    return RadioState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      signal: signal ?? this.signal,
      mode: mode ?? this.mode,
      band: band ?? this.band,
      cells: cells ?? this.cells,
      cellLock: cellLock ?? this.cellLock,
      atResult: atResult ?? this.atResult,
      plmnEntries: plmnEntries ?? this.plmnEntries,
      plmnLock: plmnLock ?? this.plmnLock,
      simStatus: simStatus ?? this.simStatus,
      unlockSim: unlockSim ?? this.unlockSim,
      atResultMap: atResultMap ?? this.atResultMap,
      scanResult: clearScanResult ? null : (scanResult ?? this.scanResult),
      operatorResult: operatorResult ?? this.operatorResult,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage
          ? null
          : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      actionLoading,
      signal,
      mode,
      band,
      cells,
      cellLock,
      atResult,
      plmnEntries,
      plmnLock,
      simStatus,
      unlockSim,
      atResultMap ?? const <String, dynamic>{},
      scanResult ?? const <String, dynamic>{},
      operatorResult ?? const <String, dynamic>{},
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}

part of 'radio_bloc.dart';

class RadioState extends Equatable {
  const RadioState({
    required this.loading,
    required this.actionLoading,
    required this.signal,
    required this.mode,
    required this.band,
    required this.cells,
    required this.phyCellLock,
    required this.atResult,
    required this.plmnEntries,
    required this.plmnLock,
    required this.simStatus,
    required this.unlockSim,
    required this.currentCardType,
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
      phyCellLock = const PhyCellLock(),
      atResult = '',
      plmnEntries = const <PlmnEntry>[],
      plmnLock = const PlmnLock(),
      simStatus = const SimStatus(),
      unlockSim = const UnlockSim(),
      currentCardType = null,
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
  final PhyCellLock phyCellLock;
  final String atResult;
  final List<PlmnEntry> plmnEntries;
  final PlmnLock plmnLock;
  final SimStatus simStatus;
  final UnlockSim unlockSim;
  final String? currentCardType;
  final AtCommand? atResultMap;
  final PciScan? scanResult;
  final CommandResult? operatorResult;
  final String? errorMessage;
  final String? successMessage;

  RadioState copyWith({
    bool? loading,
    bool? actionLoading,
    NetworkSignal? signal,
    NetworkMode? mode,
    BandLock? band,
    NeighborCell? cells,
    PhyCellLock? phyCellLock,
    String? atResult,
    List<PlmnEntry>? plmnEntries,
    PlmnLock? plmnLock,
    SimStatus? simStatus,
    UnlockSim? unlockSim,
    String? currentCardType,
    AtCommand? atResultMap,
    PciScan? scanResult,
    CommandResult? operatorResult,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
    bool clearScanResult = false,
    bool clearAtResultMap = false,
  }) {
    return RadioState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      signal: signal ?? this.signal,
      mode: mode ?? this.mode,
      band: band ?? this.band,
      cells: cells ?? this.cells,
      phyCellLock: phyCellLock ?? this.phyCellLock,
      atResult: atResult ?? this.atResult,
      plmnEntries: plmnEntries ?? this.plmnEntries,
      plmnLock: plmnLock ?? this.plmnLock,
      simStatus: simStatus ?? this.simStatus,
      unlockSim: unlockSim ?? this.unlockSim,
      currentCardType: currentCardType ?? this.currentCardType,
      atResultMap: clearAtResultMap ? null : (atResultMap ?? this.atResultMap),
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
      phyCellLock,
      atResult,
      plmnEntries,
      plmnLock,
      simStatus,
      unlockSim,
      currentCardType,
      atResultMap,
      scanResult,
      operatorResult,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}

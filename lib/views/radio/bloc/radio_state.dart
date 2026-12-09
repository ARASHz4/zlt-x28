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
    this.atResultMap,
    this.scanResult,
    this.operatorResult,
    this.errorMessage,
    this.successMessage,
  });

  const RadioState.initial()
      : loading = true,
        actionLoading = false,
        signal = const <String, dynamic>{},
        mode = const <String, dynamic>{},
        band = const <String, dynamic>{},
        cells = const <String, dynamic>{},
        cellLock = const <String, dynamic>{},
        atResult = '',
        atResultMap = null,
        scanResult = null,
        operatorResult = null,
        errorMessage = null,
        successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> signal;
  final Map<String, dynamic> mode;
  final Map<String, dynamic> band;
  final Map<String, dynamic> cells;
  final Map<String, dynamic> cellLock;
  final String atResult;
  final Map<String, dynamic>? atResultMap;
  final Map<String, dynamic>? scanResult;
  final Map<String, dynamic>? operatorResult;
  final String? errorMessage;
  final String? successMessage;

  RadioState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? signal,
    Map<String, dynamic>? mode,
    Map<String, dynamic>? band,
    Map<String, dynamic>? cells,
    Map<String, dynamic>? cellLock,
    String? atResult,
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
      atResultMap: atResultMap ?? this.atResultMap,
      scanResult: clearScanResult ? null : (scanResult ?? this.scanResult),
      operatorResult: operatorResult ?? this.operatorResult,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage ? null : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading, actionLoading, signal, mode, band, cells, cellLock, atResult,
      atResultMap ?? const <String, dynamic>{},
      scanResult ?? const <String, dynamic>{},
      operatorResult ?? const <String, dynamic>{},
      errorMessage ?? '', successMessage ?? '',
    ];
  }
}

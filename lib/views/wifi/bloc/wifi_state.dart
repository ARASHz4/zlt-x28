part of 'wifi_bloc.dart';

class WifiState extends Equatable {
  const WifiState({
    required this.loading,
    required this.actionLoading,
    required this.wifi24,
    required this.wifi5,
    required this.wireless,
    required this.wifi5gMain,
    required this.wifi24Slots,
    required this.wifi5gSlots,
    required this.advance24,
    required this.advance5g,
    required this.tpcSwitch,
    required this.wps,
    required this.macFilter24,
    required this.macFilter5g,
    this.wpsRandomPin,
    this.errorMessage,
    this.successMessage,
  });

  const WifiState.initial()
    : loading = true,
      actionLoading = false,
      wifi24 = const <String, dynamic>{},
      wifi5 = const <String, dynamic>{},
      wireless = const <String, dynamic>{},
      wifi5gMain = const <String, dynamic>{},
      wifi24Slots = const <Map<String, dynamic>>[],
      wifi5gSlots = const <Map<String, dynamic>>[],
      advance24 = const <String, dynamic>{},
      advance5g = const <String, dynamic>{},
      tpcSwitch = '0',
      wps = const <String, dynamic>{},
      macFilter24 = const <String, dynamic>{},
      macFilter5g = const <String, dynamic>{},
      wpsRandomPin = null,
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> wifi24;
  final Map<String, dynamic> wifi5;
  final Map<String, dynamic> wireless;
  final Map<String, dynamic> wifi5gMain;
  final List<Map<String, dynamic>> wifi24Slots;
  final List<Map<String, dynamic>> wifi5gSlots;
  final Map<String, dynamic> advance24;
  final Map<String, dynamic> advance5g;
  final String tpcSwitch;
  final Map<String, dynamic> wps;
  final Map<String, dynamic> macFilter24;
  final Map<String, dynamic> macFilter5g;
  final String? wpsRandomPin;
  final String? errorMessage;
  final String? successMessage;

  WifiState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? wifi24,
    Map<String, dynamic>? wifi5,
    Map<String, dynamic>? wireless,
    Map<String, dynamic>? wifi5gMain,
    List<Map<String, dynamic>>? wifi24Slots,
    List<Map<String, dynamic>>? wifi5gSlots,
    Map<String, dynamic>? advance24,
    Map<String, dynamic>? advance5g,
    String? tpcSwitch,
    Map<String, dynamic>? wps,
    Map<String, dynamic>? macFilter24,
    Map<String, dynamic>? macFilter5g,
    String? wpsRandomPin,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
    bool clearRandomPin = false,
  }) {
    return WifiState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      wifi24: wifi24 ?? this.wifi24,
      wifi5: wifi5 ?? this.wifi5,
      wireless: wireless ?? this.wireless,
      wifi5gMain: wifi5gMain ?? this.wifi5gMain,
      wifi24Slots: wifi24Slots ?? this.wifi24Slots,
      wifi5gSlots: wifi5gSlots ?? this.wifi5gSlots,
      advance24: advance24 ?? this.advance24,
      advance5g: advance5g ?? this.advance5g,
      tpcSwitch: tpcSwitch ?? this.tpcSwitch,
      wps: wps ?? this.wps,
      macFilter24: macFilter24 ?? this.macFilter24,
      macFilter5g: macFilter5g ?? this.macFilter5g,
      wpsRandomPin: clearRandomPin ? null : (wpsRandomPin ?? this.wpsRandomPin),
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
      wifi24,
      wifi5,
      wireless,
      wifi5gMain,
      wifi24Slots,
      wifi5gSlots,
      advance24,
      advance5g,
      tpcSwitch,
      wps,
      macFilter24,
      macFilter5g,
      wpsRandomPin ?? '',
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}

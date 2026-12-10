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
    required this.initPage,
    required this.wlanPara,
    required this.clients24,
    required this.clients5g,
    required this.wps5g,
    required this.wifiPower,
    required this.wpsWaiting,
    this.wpsRandomPin,
    this.errorMessage,
    this.successMessage,
  });

  const WifiState.initial()
    : loading = true,
      actionLoading = false,
      wifi24 = const WifiInfo(),
      wifi5 = const WifiInfo(),
      wireless = const WirelessConfig(),
      wifi5gMain = const Wireless5gConfig(),
      wifi24Slots = const <WirelessConfig>[],
      wifi5gSlots = const <Wireless5gConfig>[],
      advance24 = const WirelessAdvance(),
      advance5g = const Wireless5gAdvance(),
      tpcSwitch = '0',
      wps = const WpsConfig(),
      macFilter24 = const MacFilterConfig(),
      macFilter5g = const MacFilterConfig(),
      initPage = const InitPage(),
      wlanPara = null,
      clients24 = const <ConnectedClient>[],
      clients5g = const <ConnectedClient>[],
      wps5g = const WpsConfig(),
      wifiPower = const WifiPower(),
      wpsWaiting = false,
      wpsRandomPin = null,
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final WifiInfo wifi24;
  final WifiInfo wifi5;
  final WirelessConfig wireless;
  final Wireless5gConfig wifi5gMain;
  final List<WirelessConfig> wifi24Slots;
  final List<Wireless5gConfig> wifi5gSlots;
  final WirelessAdvance advance24;
  final Wireless5gAdvance advance5g;
  final String tpcSwitch;
  final WpsConfig wps;
  final MacFilterConfig macFilter24;
  final MacFilterConfig macFilter5g;
  final InitPage initPage;
  final WlanPara? wlanPara;
  final List<ConnectedClient> clients24;
  final List<ConnectedClient> clients5g;
  final WpsConfig wps5g;
  final WifiPower wifiPower;
  final bool wpsWaiting;
  final String? wpsRandomPin;
  final String? errorMessage;
  final String? successMessage;

  WifiState copyWith({
    bool? loading,
    bool? actionLoading,
    WifiInfo? wifi24,
    WifiInfo? wifi5,
    WirelessConfig? wireless,
    Wireless5gConfig? wifi5gMain,
    List<WirelessConfig>? wifi24Slots,
    List<Wireless5gConfig>? wifi5gSlots,
    WirelessAdvance? advance24,
    Wireless5gAdvance? advance5g,
    String? tpcSwitch,
    WpsConfig? wps,
    MacFilterConfig? macFilter24,
    MacFilterConfig? macFilter5g,
    InitPage? initPage,
    WlanPara? wlanPara,
    List<ConnectedClient>? clients24,
    List<ConnectedClient>? clients5g,
    WpsConfig? wps5g,
    WifiPower? wifiPower,
    bool? wpsWaiting,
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
      initPage: initPage ?? this.initPage,
      wlanPara: wlanPara ?? this.wlanPara,
      clients24: clients24 ?? this.clients24,
      clients5g: clients5g ?? this.clients5g,
      wps5g: wps5g ?? this.wps5g,
      wifiPower: wifiPower ?? this.wifiPower,
      wpsWaiting: wpsWaiting ?? this.wpsWaiting,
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
      initPage,
      wlanPara,
      clients24,
      clients5g,
      wps5g,
      wifiPower,
      wpsWaiting,
      wpsRandomPin ?? '',
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}

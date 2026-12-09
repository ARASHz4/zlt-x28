part of 'network_bloc.dart';

class NetworkState extends Equatable {
  const NetworkState({
    required this.loading,
    required this.actionLoading,
    required this.wan,
    required this.lan,
    required this.lte,
    required this.dhcp,
    required this.multiDhcp,
    required this.vlan,
    required this.staticLease,
    required this.ipMacBinding,
    required this.routeTable,
    this.errorMessage,
    this.successMessage,
  });

  const NetworkState.initial()
    : loading = true,
      actionLoading = false,
      wan = const <String, dynamic>{},
      lan = const <String, dynamic>{},
      lte = const <String, dynamic>{},
      dhcp = const <String, dynamic>{},
      multiDhcp = const <String, dynamic>{},
      vlan = const <String, dynamic>{},
      staticLease = const <dynamic>[],
      ipMacBinding = const <dynamic>[],
      routeTable = const <dynamic>[],
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> wan;
  final Map<String, dynamic> lan;
  final Map<String, dynamic> lte;
  final Map<String, dynamic> dhcp;
  final Map<String, dynamic> multiDhcp;
  final Map<String, dynamic> vlan;
  final List<dynamic> staticLease;
  final List<dynamic> ipMacBinding;
  final List<dynamic> routeTable;
  final String? errorMessage;
  final String? successMessage;

  NetworkState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? wan,
    Map<String, dynamic>? lan,
    Map<String, dynamic>? lte,
    Map<String, dynamic>? dhcp,
    Map<String, dynamic>? multiDhcp,
    Map<String, dynamic>? vlan,
    List<dynamic>? staticLease,
    List<dynamic>? ipMacBinding,
    List<dynamic>? routeTable,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return NetworkState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      wan: wan ?? this.wan,
      lan: lan ?? this.lan,
      lte: lte ?? this.lte,
      dhcp: dhcp ?? this.dhcp,
      multiDhcp: multiDhcp ?? this.multiDhcp,
      vlan: vlan ?? this.vlan,
      staticLease: staticLease ?? this.staticLease,
      ipMacBinding: ipMacBinding ?? this.ipMacBinding,
      routeTable: routeTable ?? this.routeTable,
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
      wan,
      lan,
      lte,
      dhcp,
      multiDhcp,
      vlan,
      staticLease,
      ipMacBinding,
      routeTable,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}

part of 'wifi_bloc.dart';

class WifiState extends Equatable {
  const WifiState({
    required this.loading,
    required this.actionLoading,
    required this.wifi24,
    required this.wifi5,
    required this.wireless,
    this.errorMessage,
    this.successMessage,
  });

  const WifiState.initial()
    : loading = true,
      actionLoading = false,
      wifi24 = const <String, dynamic>{},
      wifi5 = const <String, dynamic>{},
      wireless = const <String, dynamic>{},
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> wifi24;
  final Map<String, dynamic> wifi5;
  final Map<String, dynamic> wireless;
  final String? errorMessage;
  final String? successMessage;

  WifiState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? wifi24,
    Map<String, dynamic>? wifi5,
    Map<String, dynamic>? wireless,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return WifiState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      wifi24: wifi24 ?? this.wifi24,
      wifi5: wifi5 ?? this.wifi5,
      wireless: wireless ?? this.wireless,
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
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}

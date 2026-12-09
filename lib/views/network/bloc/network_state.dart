part of 'network_bloc.dart';

class NetworkState extends Equatable {
  const NetworkState({
    required this.loading,
    required this.actionLoading,
    required this.wan,
    required this.lan,
    required this.lte,
    this.errorMessage,
    this.successMessage,
  });

  const NetworkState.initial()
      : loading = true,
        actionLoading = false,
        wan = const <String, dynamic>{},
        lan = const <String, dynamic>{},
        lte = const <String, dynamic>{},
        errorMessage = null,
        successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> wan;
  final Map<String, dynamic> lan;
  final Map<String, dynamic> lte;
  final String? errorMessage;
  final String? successMessage;

  NetworkState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? wan,
    Map<String, dynamic>? lan,
    Map<String, dynamic>? lte,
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
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage ? null : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[loading, actionLoading, wan, lan, lte, errorMessage ?? '', successMessage ?? ''];
  }
}

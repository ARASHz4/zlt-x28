part of 'advanced_bloc.dart';

class AdvancedState extends Equatable {
  const AdvancedState({
    required this.loading,
    required this.method,
    this.result,
    this.errorMessage,
  });

  const AdvancedState.initial()
    : loading = false,
      method = 'GET',
      result = null,
      errorMessage = null;

  final bool loading;
  final String method;
  final Map<String, dynamic>? result;
  final String? errorMessage;

  AdvancedState copyWith({
    bool? loading,
    String? method,
    Map<String, dynamic>? result,
    String? errorMessage,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return AdvancedState(
      loading: loading ?? this.loading,
      method: method ?? this.method,
      result: clearResult ? null : (result ?? this.result),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      method,
      result ?? const <String, dynamic>{},
      errorMessage ?? '',
    ];
  }
}

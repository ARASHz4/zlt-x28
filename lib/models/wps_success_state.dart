class WpsSuccessState {
  const WpsSuccessState({this.state});

  final String? state;

  factory WpsSuccessState.fromJson(Map<String, dynamic> json) {
    return WpsSuccessState(state: json['wps_is_success_state']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (state != null) {
      result['wps_is_success_state'] = state;
    }
    return result;
  }

  WpsSuccessState copyWith({String? state}) {
    return WpsSuccessState(state: state ?? this.state);
  }
}

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/network_api.dart';

part 'network_event.dart';
part 'network_state.dart';

class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  NetworkBloc({required this._networkApi})
      : super(const NetworkState.initial()) {
    on<NetworkStarted>(_onLoad);
    on<NetworkRefreshed>(_onLoad);
    on<NetworkConnectRequested>(_onConnect);
    on<NetworkDisconnectRequested>(_onDisconnect);
  }

  final NetworkApi _networkApi;

  Future<void> _onLoad(NetworkEvent event, Emitter<NetworkState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final wanRes = await _networkApi.getWanInfo();
    final lanRes = await _networkApi.getLanInfo();
    final lteRes = await _networkApi.getLteStatus();

    String? err;
    if (wanRes.isFailure) {
      err = wanRes.error?.displayMessage();
    } else if (lanRes.isFailure) {
      err = lanRes.error?.displayMessage();
    } else if (lteRes.isFailure) {
      err = lteRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        wan: wanRes.data?.toJson() ?? const <String, dynamic>{},
        lan: lanRes.data?.toJson() ?? const <String, dynamic>{},
        lte: lteRes.data?.toJson() ?? const <String, dynamic>{},
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<void> _onConnect(NetworkConnectRequested event, Emitter<NetworkState> emit) async {
    emit(state.copyWith(actionLoading: true, clearError: true, clearMessage: true));
    final res = await _networkApi.connectNetwork();
    if (res.isFailure) {
      emit(state.copyWith(actionLoading: false, errorMessage: res.error?.displayMessage() ?? 'Error'));
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'connect'));
    add(const NetworkRefreshed());
  }

  Future<void> _onDisconnect(NetworkDisconnectRequested event, Emitter<NetworkState> emit) async {
    emit(state.copyWith(actionLoading: true, clearError: true, clearMessage: true));
    final res = await _networkApi.disconnectNetwork();
    if (res.isFailure) {
      emit(state.copyWith(actionLoading: false, errorMessage: res.error?.displayMessage() ?? 'Error'));
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'disconnect'));
    add(const NetworkRefreshed());
  }
}

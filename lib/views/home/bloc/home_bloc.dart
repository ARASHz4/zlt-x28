import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/http/auth_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/models/session_user.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required SessionUser session, required this._sessionStorage})
    : _client = BaseHttpClient(host: session.host)
        ..setSession(sessionId: session.sessionId, language: session.language),
      super(HomeState(session: session, index: 0, loggingOut: false)) {
    _authApi = AuthApi(_client);
    on<HomeTabChanged>(_onTabChanged);
    on<HomeLanguageChanged>(_onLanguageChanged);
    on<HomeLogoutRequested>(_onLogoutRequested);
  }

  final SessionStorage _sessionStorage;
  final BaseHttpClient _client;
  late final AuthApi _authApi;

  BaseHttpClient get client {
    return _client;
  }

  void _onTabChanged(HomeTabChanged event, Emitter<HomeState> emit) {
    emit(state.copyWith(index: event.index));
  }

  Future<void> _onLanguageChanged(
    HomeLanguageChanged event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.session.copyWith(
      language: event.languageCode.toUpperCase(),
    );
    await _sessionStorage.save(updated);
    _client.setSession(language: updated.language);
    emit(state.copyWith(session: updated));
  }

  Future<void> _onLogoutRequested(
    HomeLogoutRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(loggingOut: true, clearError: true));
    final res = await _authApi.logout();
    await _sessionStorage.clear();
    final errorMessage = res.isFailure ? res.error?.displayMessage() : null;
    emit(
      state.copyWith(
        loggingOut: false,
        loggedOut: true,
        errorMessage: errorMessage,
        clearError: errorMessage == null,
      ),
    );
  }
}

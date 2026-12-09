import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/settings_storage.dart';

part 'application_state.dart';

class ApplicationCubit extends Cubit<ApplicationState> {
  ApplicationCubit(this._settings) : super(const ApplicationState.initial());

  final SettingsStorage _settings;

  Future<void> load() async {
    final loaded = await _settings.load();
    emit(
      state.copyWith(
        locale: Locale(loaded.language),
        themeMode: loaded.themeMode,
      ),
    );
  }

  Future<void> changeLanguage(String languageCode) async {
    await _settings.saveLanguage(languageCode);
    emit(state.copyWith(locale: Locale(languageCode)));
  }

  Future<void> changeTheme(ThemeMode mode) async {
    await _settings.saveThemeMode(mode);
    emit(state.copyWith(themeMode: mode));
  }
}

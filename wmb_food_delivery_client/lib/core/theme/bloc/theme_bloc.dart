import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeKey = 'theme_mode';
  final SharedPreferences sharedPreferences;

  ThemeBloc(this.sharedPreferences) : super(ThemeState.initial()) {
    on<ThemeLoaded>(_onThemeLoaded);
    on<ThemeChanged>(_onThemeChanged);
  }

  void _onThemeLoaded(ThemeLoaded event, Emitter<ThemeState> emit) {
    final isDarkMode = sharedPreferences.getBool(_themeKey) ?? false;
    emit(state.copyWith(
      isDarkMode: isDarkMode,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
    ));
  }

  Future<void> _onThemeChanged(
    ThemeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    await sharedPreferences.setBool(_themeKey, event.isDarkMode);
    emit(state.copyWith(
      isDarkMode: event.isDarkMode,
      themeMode: event.isDarkMode ? ThemeMode.dark : ThemeMode.light,
    ));
  }
}


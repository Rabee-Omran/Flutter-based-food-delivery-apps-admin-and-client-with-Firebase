import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/session_manager.dart';

abstract class LocaleEvent extends Equatable {
  const LocaleEvent();
  @override
  List<Object?> get props => [];
}

class LocaleChanged extends LocaleEvent {
  final Locale locale;
  const LocaleChanged(this.locale);
  @override
  List<Object?> get props => [locale];
}

class LocaleLoadStarted extends LocaleEvent {
  const LocaleLoadStarted();
}

class LocaleState extends Equatable {
  final Locale locale;
  const LocaleState(this.locale);
  @override
  List<Object?> get props => [locale];
}

class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  final SessionManager sessionManager;

  LocaleBloc(this.sessionManager) : super(const LocaleState(Locale('en'))) {
    on<LocaleChanged>(_onLocaleChanged);
    on<LocaleLoadStarted>(_onLocaleLoadStarted);
  }

  Future<void> _onLocaleChanged(
    LocaleChanged event,
    Emitter<LocaleState> emit,
  ) async {
    await sessionManager.saveLanguage(event.locale.languageCode);
    emit(LocaleState(event.locale));
  }

  void _onLocaleLoadStarted(
    LocaleLoadStarted event,
    Emitter<LocaleState> emit,
  ) {
    final langCode = sessionManager.getLanguage();
    if (langCode != null) {
      emit(LocaleState(Locale(langCode)));
    }
  }
}

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/watch_order_tracking_usecase.dart';
import 'tracking_event.dart';
import 'tracking_state.dart';

class TrackingBloc extends Bloc<TrackingEvent, TrackingState> {
  final WatchOrderTrackingUseCase watchOrderTrackingUseCase;
  StreamSubscription? _trackingSubscription;

  TrackingBloc({required this.watchOrderTrackingUseCase})
    : super(TrackingInitial()) {
    on<TrackingStarted>(_onTrackingStarted);
    on<TrackingStopped>(_onTrackingStopped);
    on<_TrackingDataReceived>(_onTrackingDataReceived);
    on<_TrackingErrorOccurred>(_onTrackingErrorOccurred);
  }

  Future<void> _onTrackingStarted(
    TrackingStarted event,
    Emitter<TrackingState> emit,
  ) async {
    emit(TrackingLoading());

    await _trackingSubscription?.cancel();

    _trackingSubscription = watchOrderTrackingUseCase(event.orderId).listen((
      result,
    ) {
      result.fold(
        (failure) => add(_TrackingErrorOccurred(failure.message)),
        (tracking) => add(_TrackingDataReceived(tracking)),
      );
    });
  }

  Future<void> _onTrackingDataReceived(
    _TrackingDataReceived event,
    Emitter<TrackingState> emit,
  ) async {
    emit(TrackingLoaded(event.tracking));
  }

  Future<void> _onTrackingErrorOccurred(
    _TrackingErrorOccurred event,
    Emitter<TrackingState> emit,
  ) async {
    emit(TrackingError(event.message));
  }

  Future<void> _onTrackingStopped(
    TrackingStopped event,
    Emitter<TrackingState> emit,
  ) async {
    await _trackingSubscription?.cancel();
    _trackingSubscription = null;
    emit(TrackingInitial());
  }

  @override
  Future<void> close() {
    _trackingSubscription?.cancel();
    return super.close();
  }
}

class _TrackingDataReceived extends TrackingEvent {
  final dynamic tracking;

  _TrackingDataReceived(this.tracking);

  @override
  List<Object?> get props => [tracking];
}

class _TrackingErrorOccurred extends TrackingEvent {
  final String message;

  _TrackingErrorOccurred(this.message);

  @override
  List<Object?> get props => [message];
}

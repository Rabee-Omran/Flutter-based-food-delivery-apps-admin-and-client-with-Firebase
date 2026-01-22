import 'package:equatable/equatable.dart';

import '../../domain/entities/order_tracking_entity.dart';

abstract class TrackingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TrackingInitial extends TrackingState {}

class TrackingLoading extends TrackingState {}

class TrackingLoaded extends TrackingState {
  final OrderTrackingEntity tracking;

  TrackingLoaded(this.tracking);

  @override
  List<Object?> get props => [tracking];
}

class TrackingError extends TrackingState {
  final String message;

  TrackingError(this.message);

  @override
  List<Object?> get props => [message];
}

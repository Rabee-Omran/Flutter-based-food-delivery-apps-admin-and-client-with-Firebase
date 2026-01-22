import 'package:equatable/equatable.dart';

abstract class TrackingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TrackingStarted extends TrackingEvent {
  final String orderId;

  TrackingStarted(this.orderId);

  @override
  List<Object?> get props => [orderId];
}

class TrackingStopped extends TrackingEvent {}

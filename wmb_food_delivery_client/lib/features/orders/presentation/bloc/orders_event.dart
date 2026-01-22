import 'package:equatable/equatable.dart';

abstract class OrdersEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class OrdersRequested extends OrdersEvent {
  final String userId;

  OrdersRequested(this.userId);

  @override
  List<Object?> get props => [userId];
}

class WatchOrdersStarted extends OrdersEvent {
  final String userId;

  WatchOrdersStarted(this.userId);

  @override
  List<Object?> get props => [userId];
}

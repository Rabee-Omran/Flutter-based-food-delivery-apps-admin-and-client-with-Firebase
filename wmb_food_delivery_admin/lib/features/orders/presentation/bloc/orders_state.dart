import 'package:equatable/equatable.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';

abstract class OrdersState extends Equatable {
  const OrdersState();

  @override
  List<Object> get props => [];
}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersLoaded extends OrdersState {
  final List<OrderEntity> orders;

  const OrdersLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}

class OrderDetailsLoaded extends OrdersState {
  final OrderEntity order;
  final List<OrderItemEntity> items;

  const OrderDetailsLoaded(this.order, this.items);

  @override
  List<Object> get props => [order, items];
}

class OrdersError extends OrdersState {
  final String message;

  const OrdersError(this.message);

  @override
  List<Object> get props => [message];
}

class OrderStatusUpdated extends OrdersState {
  final String message;

  const OrderStatusUpdated(this.message);

  @override
  List<Object> get props => [message];
}

class OrderUpdating extends OrdersState {}

class OrderUpdateSuccess extends OrdersState {
  final String message;

  const OrderUpdateSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class OrderUpdateError extends OrdersState {
  final String message;

  const OrderUpdateError(this.message);

  @override
  List<Object> get props => [message];
}

class DriverSimulationActive extends OrdersState {
  final String orderId;

  const DriverSimulationActive(this.orderId);

  @override
  List<Object> get props => [orderId];
}

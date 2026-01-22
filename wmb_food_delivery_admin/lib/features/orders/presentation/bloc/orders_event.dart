import 'package:equatable/equatable.dart';

import '../../domain/entities/driver_info.dart';
import '../../domain/entities/order.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object> get props => [];
}

class LoadOrders extends OrdersEvent {}

class WatchOrdersStarted extends OrdersEvent {}

class LoadOrderDetails extends OrdersEvent {
  final OrderEntity order;

  const LoadOrderDetails(this.order);

  @override
  List<Object> get props => [order];
}

class UpdateStatus extends OrdersEvent {
  final String orderId;
  final String status;
  final OrderEntity order; // Useful for passing entity back in states

  const UpdateStatus(this.orderId, this.status, this.order);

  @override
  List<Object> get props => [orderId, status, order];
}

class UpdateOrderStatus extends OrdersEvent {
  final String orderId;
  final String status;
  final String? cancellationReason;

  const UpdateOrderStatus({
    required this.orderId,
    required this.status,
    this.cancellationReason,
  });

  @override
  List<Object> get props => [orderId, status, cancellationReason ?? ''];
}

class UpdateDeliveryStatus extends OrdersEvent {
  final String orderId;
  final String status;
  final String? cancellationReason;

  const UpdateDeliveryStatus({
    required this.orderId,
    required this.status,
    this.cancellationReason,
  });

  @override
  List<Object> get props => [orderId, status, cancellationReason ?? ''];
}

class AssignDriver extends OrdersEvent {
  final String orderId;
  final DriverInfo driverInfo;

  const AssignDriver({required this.orderId, required this.driverInfo});

  @override
  List<Object> get props => [orderId, driverInfo];
}

class UpdateDriverLocation extends OrdersEvent {
  final String orderId;
  final double lat;
  final double lng;

  const UpdateDriverLocation({
    required this.orderId,
    required this.lat,
    required this.lng,
  });

  @override
  List<Object> get props => [orderId, lat, lng];
}

class UpdateETA extends OrdersEvent {
  final String orderId;
  final DateTime estimatedDeliveryTime;

  const UpdateETA({required this.orderId, required this.estimatedDeliveryTime});

  @override
  List<Object> get props => [orderId, estimatedDeliveryTime];
}

class StartDriverSimulation extends OrdersEvent {
  final String orderId;
  final double? currentLat;
  final double? currentLng;
  final double? userLat; // Destination
  final double? userLng; // Destination

  const StartDriverSimulation({
    required this.orderId,
    this.currentLat,
    this.currentLng,
    this.userLat,
    this.userLng,
  });

  @override
  List<Object> get props => [
    orderId,
    currentLat ?? 0,
    currentLng ?? 0,
    userLat ?? 0,
    userLng ?? 0,
  ];
}

class StopDriverSimulation extends OrdersEvent {}

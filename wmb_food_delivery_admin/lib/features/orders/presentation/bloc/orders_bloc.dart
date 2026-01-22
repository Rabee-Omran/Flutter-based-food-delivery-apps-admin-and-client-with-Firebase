import 'dart:async';
import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/order.dart';
import '../../domain/usecases/assign_driver_usecase.dart';
import '../../domain/usecases/get_order_items_usecase.dart';
import '../../domain/usecases/get_orders_usecase.dart';
import '../../domain/usecases/update_delivery_status_usecase.dart';
import '../../domain/usecases/update_driver_location_usecase.dart';
import '../../domain/usecases/update_eta_usecase.dart';
import '../../domain/usecases/update_order_status_usecase.dart';
import '../../domain/usecases/watch_orders_usecase.dart';
import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final GetOrdersUseCase getOrdersUseCase;
  final GetOrderItemsUseCase getOrderItemsUseCase;
  final WatchOrdersUseCase watchOrdersUseCase;
  final UpdateOrderStatusUseCase updateOrderStatusUseCase;
  final UpdateDeliveryStatusUseCase updateDeliveryStatusUseCase;
  final AssignDriverUseCase assignDriverUseCase;
  final UpdateDriverLocationUseCase updateDriverLocationUseCase;
  final UpdateETAUseCase updateETAUseCase;

  Timer? _driverSimulationTimer;
  String? _simulatedOrderId;
  double? _currentLat;
  double? _currentLng;
  double? _userLat; // Destination
  double? _userLng; // Destination
  final Random _random = Random();

  OrdersBloc({
    required this.getOrdersUseCase,
    required this.getOrderItemsUseCase,
    required this.watchOrdersUseCase,
    required this.updateOrderStatusUseCase,
    required this.updateDeliveryStatusUseCase,
    required this.assignDriverUseCase,
    required this.updateDriverLocationUseCase,
    required this.updateETAUseCase,
  }) : super(OrdersInitial()) {
    on<LoadOrders>(_onLoadOrders);
    on<WatchOrdersStarted>(_onWatchOrdersStarted);
    on<LoadOrderDetails>(_onLoadOrderDetails);
    on<UpdateStatus>(_onUpdateStatus);
    on<UpdateOrderStatus>(_onUpdateOrderStatus);
    on<UpdateDeliveryStatus>(_onUpdateDeliveryStatus);
    on<AssignDriver>(_onAssignDriver);
    on<UpdateDriverLocation>(_onUpdateDriverLocation);
    on<UpdateETA>(_onUpdateETA);
    on<StartDriverSimulation>(_onStartDriverSimulation);
    on<StopDriverSimulation>(_onStopDriverSimulation);
  }

  Future<void> _onLoadOrders(
    LoadOrders event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    final result = await getOrdersUseCase(const NoParams());
    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (orders) => emit(OrdersLoaded(orders)),
    );
  }

  Future<void> _onLoadOrderDetails(
    LoadOrderDetails event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    final result = await getOrderItemsUseCase(event.order.id);
    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (items) => emit(OrderDetailsLoaded(event.order, items)),
    );
  }

  Future<void> _onUpdateStatus(
    UpdateStatus event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    final result = await updateOrderStatusUseCase(
      UpdateOrderStatusParams(orderId: event.orderId, status: event.status),
    );
    result.fold((failure) => emit(OrdersError(failure.message)), (_) {
      emit(const OrderStatusUpdated('Order status updated successfully'));
    });
  }

  Future<void> _onWatchOrdersStarted(
    WatchOrdersStarted event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());

    await emit.forEach<Either<Failure, List<OrderEntity>>>(
      watchOrdersUseCase(),
      onData: (result) {
        return result.fold(
          (failure) => OrdersError(failure.message),
          (orders) => OrdersLoaded(orders),
        );
      },
    );
  }

  Future<void> _onUpdateOrderStatus(
    UpdateOrderStatus event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrderUpdating());
    final result = await updateOrderStatusUseCase(
      UpdateOrderStatusParams(
        orderId: event.orderId,
        status: event.status,
        cancellationReason: event.cancellationReason,
      ),
    );

    await result.fold(
      (failure) {
        emit(OrderUpdateError(failure.message));
        return Future.value();
      },
      (_) async {
        // If order status is set to delivered, automatically set delivery status to delivered
        if (event.status == 'delivered') {
          final deliveryResult = await updateDeliveryStatusUseCase(
            UpdateDeliveryStatusParams(
              orderId: event.orderId,
              status: 'delivered',
            ),
    );
          deliveryResult.fold(
            (failure) => emit(OrderUpdateError(failure.message)),
            (_) => emit(
              const OrderUpdateSuccess(
                'Order and delivery status updated to delivered',
              ),
            ),
          );
        } else if (event.status == 'canceled') {
          final deliveryResult = await updateDeliveryStatusUseCase(
            UpdateDeliveryStatusParams(
              orderId: event.orderId,
              status: 'canceled',
              cancellationReason: event.cancellationReason,
            ),
          );
          deliveryResult.fold(
      (failure) => emit(OrderUpdateError(failure.message)),
            (_) => emit(
              const OrderUpdateSuccess(
                'Order and delivery status updated to canceled',
              ),
            ),
          );
        } else {
          emit(const OrderUpdateSuccess('Order status updated successfully'));
        }
      },
    );
  }

  Future<void> _onUpdateDeliveryStatus(
    UpdateDeliveryStatus event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrderUpdating());
    final result = await updateDeliveryStatusUseCase(
      UpdateDeliveryStatusParams(
        orderId: event.orderId,
        status: event.status,
        cancellationReason: event.cancellationReason,
      ),
    );

    await result.fold(
      (failure) {
        emit(OrderUpdateError(failure.message));
        return Future.value();
      },
      (_) async {
        // If delivery status is set to delivered, automatically set order status to delivered
        if (event.status == 'delivered') {
          final orderResult = await updateOrderStatusUseCase(
            UpdateOrderStatusParams(
              orderId: event.orderId,
              status: 'delivered',
            ),
    );
          orderResult.fold(
            (failure) => emit(OrderUpdateError(failure.message)),
            (_) => emit(
              const OrderUpdateSuccess(
                'Delivery and order status updated to delivered',
              ),
            ),
          );
        } else if (event.status == 'canceled') {
          // If delivery status is set to canceled, automatically set order status to canceled
          final orderResult = await updateOrderStatusUseCase(
            UpdateOrderStatusParams(
              orderId: event.orderId,
              status: 'canceled',
              cancellationReason: event.cancellationReason,
            ),
          );
          orderResult.fold(
      (failure) => emit(OrderUpdateError(failure.message)),
      (_) => emit(
              const OrderUpdateSuccess(
                'Delivery and order status updated to canceled',
              ),
            ),
          );
        } else {
          emit(
        const OrderUpdateSuccess('Delivery status updated successfully'),
          );
        }
      },
    );
  }

  Future<void> _onAssignDriver(
    AssignDriver event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrderUpdating());
    final result = await assignDriverUseCase(
      AssignDriverParams(orderId: event.orderId, driver: event.driverInfo),
    );
    result.fold((failure) => emit(OrderUpdateError(failure.message)), (_) {
      _currentLat = event.driverInfo.lat;
      _currentLng = event.driverInfo.lng;
      emit(const OrderUpdateSuccess('Driver assigned successfully'));
    });
  }

  Future<void> _onUpdateDriverLocation(
    UpdateDriverLocation event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await updateDriverLocationUseCase(
      UpdateDriverLocationParams(
        orderId: event.orderId,
        lat: event.lat,
        lng: event.lng,
      ),
    );
    result.fold((failure) => emit(OrderUpdateError(failure.message)), (_) {
      _currentLat = event.lat;
      _currentLng = event.lng;
    });
  }

  Future<void> _onUpdateETA(UpdateETA event, Emitter<OrdersState> emit) async {
    emit(OrderUpdating());
    final result = await updateETAUseCase(
      UpdateETAParams(orderId: event.orderId, eta: event.estimatedDeliveryTime),
    );
    result.fold(
      (failure) => emit(OrderUpdateError(failure.message)),
      (_) => emit(const OrderUpdateSuccess('ETA updated successfully')),
    );
  }

  void _onStartDriverSimulation(
    StartDriverSimulation event,
    Emitter<OrdersState> emit,
  ) {
    _driverSimulationTimer?.cancel();

    _simulatedOrderId = event.orderId;

    if (event.currentLat != null && event.currentLng != null) {
      _currentLat = event.currentLat;
      _currentLng = event.currentLng;
    }
    if (event.userLat != null && event.userLng != null) {
      _userLat = event.userLat;
      _userLng = event.userLng;
    }

      if (_currentLat == null || _currentLng == null) {
        emit(
          const OrderUpdateError(
            'Cannot start simulation: Driver location not available',
          ),
        );
        return;
      }

      if (_userLat == null || _userLng == null) {
        emit(
          const OrderUpdateError(
            'Cannot start simulation: User location not available',
          ),
        );
        return;
      }

    // Start the simulation
      void scheduleNextUpdate() {
      final intervalSeconds = 2 + _random.nextInt(2);
        _driverSimulationTimer = Timer(Duration(seconds: intervalSeconds), () {
          if (_simulatedOrderId != null &&
              _currentLat != null &&
              _currentLng != null &&
              _userLat != null &&
              _userLng != null) {
            final latDiff = _userLat! - _currentLat!;
            final lngDiff = _userLng! - _currentLng!;
            final distance = (latDiff * latDiff + lngDiff * lngDiff);

            if (distance < 0.00001) {
              _driverSimulationTimer?.cancel();
            _simulatedOrderId = null;
              return;
            }

            final stepSize = 0.0015 + _random.nextDouble() * 0.0005;
            final totalDist = (latDiff.abs() + lngDiff.abs());
            final normLat = latDiff / totalDist;
            final normLng = lngDiff / totalDist;

            final newLat = _currentLat! + (normLat * stepSize);
            final newLng = _currentLng! + (normLng * stepSize);

          _currentLat = newLat;
          _currentLng = newLng;

            add(
              UpdateDriverLocation(
                orderId: _simulatedOrderId!,
                lat: newLat,
                lng: newLng,
              ),
            );

            scheduleNextUpdate();
          }
        });
      }

      scheduleNextUpdate();
      emit(DriverSimulationActive(event.orderId));
  }

  void _onStopDriverSimulation(
    StopDriverSimulation event,
    Emitter<OrdersState> emit,
  ) {
    _driverSimulationTimer?.cancel();
    _driverSimulationTimer = null;
    _simulatedOrderId = null;
    emit(OrdersInitial());
  }

  @override
  Future<void> close() {
    _driverSimulationTimer?.cancel();
    return super.close();
  }
}

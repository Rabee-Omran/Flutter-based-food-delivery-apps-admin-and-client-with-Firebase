import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/driver_info.dart';
import '../entities/order.dart';
import '../entities/order_item.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<OrderEntity>>> getOrders();
  Future<Either<Failure, List<OrderItemEntity>>> getOrderItems(String orderId);

  Stream<Either<Failure, List<OrderEntity>>> watchOrders();

  Future<Either<Failure, void>> updateOrderStatus(
    String orderId,
    String status,
    String? cancellationReason,
  );

  Future<Either<Failure, void>> updateDeliveryStatus(
    String orderId,
    String status,
    String? cancellationReason,
  );

  Future<Either<Failure, void>> assignDriver(String orderId, DriverInfo driver);

  Future<Either<Failure, void>> updateDriverLocation(
    String orderId,
    double lat,
    double lng,
  );

  Future<Either<Failure, void>> updateETA(String orderId, DateTime eta);
}

import '../models/order_model.dart';
import '../../domain/entities/order_item.dart';

abstract class OrdersRemoteDataSource {
  Future<List<OrderModel>> getOrders();
  Future<List<OrderItemEntity>> getOrderItems(String orderId);

  Stream<List<OrderModel>> watchOrders();

  Future<void> updateOrderStatus(
    String orderId,
    String status,
    String? cancellationReason,
  );
  Future<void> updateDeliveryStatus(
    String orderId,
    String status,
    String? cancellationReason,
  );
  Future<void> assignDriver(String orderId, Map<String, dynamic> driverData);
  Future<void> updateDriverLocation(String orderId, double lat, double lng);
  Future<void> updateETA(String orderId, DateTime eta);
}

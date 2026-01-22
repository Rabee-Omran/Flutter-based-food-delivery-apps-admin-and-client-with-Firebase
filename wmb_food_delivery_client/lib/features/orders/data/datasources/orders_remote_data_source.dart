import '../models/order_summary_model.dart';

abstract class OrdersRemoteDataSource {
  Future<List<OrderSummaryModel>> getUserOrders(String userId);
  Stream<List<OrderSummaryModel>> watchUserOrders(String userId);
}

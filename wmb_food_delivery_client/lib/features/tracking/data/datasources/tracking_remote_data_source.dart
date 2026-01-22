import '../models/order_tracking_model.dart';

abstract class TrackingRemoteDataSource {
  Stream<OrderTrackingModel> watchOrder(String orderId);
}

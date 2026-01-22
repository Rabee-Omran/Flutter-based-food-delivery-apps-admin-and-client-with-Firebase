import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../models/order_item_model.dart';
import '../models/order_tracking_model.dart';
import 'tracking_remote_data_source.dart';

class TrackingRemoteDataSourceImpl implements TrackingRemoteDataSource {
  final FirebaseFirestore firestore;

  TrackingRemoteDataSourceImpl({required this.firestore});

  @override
  Stream<OrderTrackingModel> watchOrder(String orderId) {
    return firestore
        .collection('orders')
        .doc(orderId)
        .snapshots()
        .asyncMap((snapshot) async {
          if (!snapshot.exists) {
            throw const ServerException('Order not found');
          }

          final itemsSnapshot = await snapshot.reference
              .collection('items')
              .get();
          final items = itemsSnapshot.docs
              .map((doc) => OrderItemModel.fromFirestore(doc))
              .toList();

          return OrderTrackingModel.fromFirestore(snapshot, items);
        })
        .handleError((error) {
          throw ServerException(error.toString());
        });
  }
}

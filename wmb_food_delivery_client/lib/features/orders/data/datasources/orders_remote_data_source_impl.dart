import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../models/order_summary_model.dart';
import 'orders_remote_data_source.dart';

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final FirebaseFirestore firestore;

  OrdersRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<OrderSummaryModel>> getUserOrders(String userId) async {
    try {
      final querySnapshot = await firestore
          .collection('orders')
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => OrderSummaryModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<OrderSummaryModel>> watchUserOrders(String userId) {
    try {
      return firestore
          .collection('orders')
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs
                .map((doc) => OrderSummaryModel.fromFirestore(doc))
                .toList(),
          );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

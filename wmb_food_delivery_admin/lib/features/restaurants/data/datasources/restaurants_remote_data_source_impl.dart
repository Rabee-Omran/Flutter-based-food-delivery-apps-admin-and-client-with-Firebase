import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../models/restaurant.dart';
import 'restaurants_remote_data_source.dart';

class RestaurantsRemoteDataSourceImpl implements RestaurantsRemoteDataSource {
  final FirebaseFirestore firestore;

  RestaurantsRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<RestaurantModel>> getRestaurants({
    required int limit,
    String? startAfterId,
  }) async {
    try {
      Query query = firestore
          .collection('restaurants')
          .orderBy('createdAt', descending: true)
          .limit(limit);

      if (startAfterId != null) {
        final lastDoc = await firestore
            .collection('restaurants')
            .doc(startAfterId)
            .get();
        if (lastDoc.exists) {
          query = query.startAfterDocument(lastDoc);
        }
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => RestaurantModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<RestaurantModel> getRestaurantById(String id) async {
    try {
      final doc = await firestore.collection('restaurants').doc(id).get();
      if (!doc.exists) {
        throw const ServerException('Restaurant not found');
      }
      return RestaurantModel.fromFirestore(doc);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> addRestaurant(RestaurantModel restaurant) async {
    try {
      await firestore.collection('restaurants').add(restaurant.toJson());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateRestaurant(RestaurantModel restaurant) async {
    try {
      await firestore
          .collection('restaurants')
          .doc(restaurant.id)
          .update(restaurant.toJson());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteRestaurant(String id) async {
    try {
      await firestore.collection('restaurants').doc(id).delete();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

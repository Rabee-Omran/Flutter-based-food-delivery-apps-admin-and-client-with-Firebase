import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../models/menu_item_model.dart';
import 'menus_remote_data_source.dart';

class MenusRemoteDataSourceImpl implements MenusRemoteDataSource {
  final FirebaseFirestore firestore;

  MenusRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<MenuItemModel>> getMenuByRestaurant(String restaurantId) async {
    try {
      final querySnapshot = await firestore
          .collection('menus')
          .where('restaurantId', isEqualTo: restaurantId)
          .orderBy('createdAt', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => MenuItemModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

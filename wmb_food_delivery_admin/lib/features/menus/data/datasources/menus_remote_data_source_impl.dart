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
      final snapshot = await firestore
          .collection('menus')
          .where('restaurantId', isEqualTo: restaurantId)
          .orderBy('createdAt', descending: false)
          .get();

      return snapshot.docs
          .map((doc) => MenuItemModel.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw ServerException('Failed to fetch menu items: ${e.toString()}');
    }
  }

  @override
  Future<void> addMenuItem(MenuItemModel menuItem) async {
    try {
      // toJson() includes variants automatically
      final menuItemData = menuItem.toJson();
      
      // Ensure variants are included (even if empty list)
      if (!menuItemData.containsKey('variants')) {
        menuItemData['variants'] = [];
      }

      await firestore.collection('menus').add(menuItemData);
    } catch (e) {
      throw ServerException('Failed to add menu item: ${e.toString()}');
    }
  }

  @override
  Future<void> updateMenuItem(MenuItemModel menuItem) async {
    try {
      // toJson() includes variants automatically
      final menuItemData = menuItem.toJson();
      
      // Ensure variants are included (even if empty list)
      if (!menuItemData.containsKey('variants')) {
        menuItemData['variants'] = [];
      }

      await firestore
          .collection('menus')
          .doc(menuItem.id)
          .update(menuItemData);
    } catch (e) {
      throw ServerException('Failed to update menu item: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteMenuItem(String id) async {
    try {
      await firestore.collection('menus').doc(id).delete();
    } catch (e) {
      throw ServerException('Failed to delete menu item: ${e.toString()}');
    }
  }
}

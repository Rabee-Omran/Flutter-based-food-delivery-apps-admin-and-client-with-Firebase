import '../models/menu_item_model.dart';

abstract class MenusRemoteDataSource {
  Future<List<MenuItemModel>> getMenuByRestaurant(String restaurantId);
  Future<void> addMenuItem(MenuItemModel menuItem);
  Future<void> updateMenuItem(MenuItemModel menuItem);
  Future<void> deleteMenuItem(String id);
}

import '../models/menu_item_model.dart';

abstract class MenusRemoteDataSource {
  Future<List<MenuItemModel>> getMenuByRestaurant(String restaurantId);
}

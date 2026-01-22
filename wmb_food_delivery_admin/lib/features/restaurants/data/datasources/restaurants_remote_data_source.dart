import '../models/restaurant.dart';

abstract class RestaurantsRemoteDataSource {
  Future<List<RestaurantModel>> getRestaurants({
    required int limit,
    String? startAfterId,
  });

  Future<RestaurantModel> getRestaurantById(String id);

  Future<void> addRestaurant(RestaurantModel restaurant);
  Future<void> updateRestaurant(RestaurantModel restaurant);
  Future<void> deleteRestaurant(String id);
}

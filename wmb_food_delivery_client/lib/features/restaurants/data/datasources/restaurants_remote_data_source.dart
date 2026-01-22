import '../models/restaurant.dart';

abstract class RestaurantsRemoteDataSource {
  Future<List<RestaurantModel>> getRestaurants({
    required int limit,
    String? startAfterId,
  });

  Future<RestaurantModel> getRestaurantById(String id);
}

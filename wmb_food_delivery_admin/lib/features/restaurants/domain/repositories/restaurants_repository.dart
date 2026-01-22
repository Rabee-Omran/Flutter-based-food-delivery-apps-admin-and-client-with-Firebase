import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../entities/restaurant.dart';

abstract class RestaurantsRepository {
  Future<Either<Failure, List<Restaurant>>> getRestaurants({
    required RestaurantPageParams params,
  });

  Future<Either<Failure, Restaurant>> getRestaurantById(String id);

  Future<Either<Failure, Unit>> addRestaurant(Restaurant restaurant);
  Future<Either<Failure, Unit>> updateRestaurant(Restaurant restaurant);
  Future<Either<Failure, Unit>> deleteRestaurant(String id);
}

class RestaurantPageParams extends Equatable {
  final int limit;
  final String? startAfterId;

  const RestaurantPageParams({this.limit = 10, this.startAfterId});

  @override
  List<Object?> get props => [limit, startAfterId];
}

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurants_repository.dart';

class UpdateRestaurantUseCase implements UseCase<Unit, Restaurant> {
  final RestaurantsRepository repository;

  UpdateRestaurantUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(Restaurant restaurant) async {
    return await repository.updateRestaurant(restaurant);
  }
}

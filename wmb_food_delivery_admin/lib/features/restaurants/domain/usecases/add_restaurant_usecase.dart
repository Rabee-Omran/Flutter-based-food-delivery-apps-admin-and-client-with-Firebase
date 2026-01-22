import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurants_repository.dart';

class AddRestaurantUseCase implements UseCase<Unit, Restaurant> {
  final RestaurantsRepository repository;

  AddRestaurantUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(Restaurant restaurant) async {
    return await repository.addRestaurant(restaurant);
  }
}

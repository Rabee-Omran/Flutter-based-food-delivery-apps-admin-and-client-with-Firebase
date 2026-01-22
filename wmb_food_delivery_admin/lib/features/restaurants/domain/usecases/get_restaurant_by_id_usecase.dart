import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurants_repository.dart';

class GetRestaurantByIdUseCase implements UseCase<Restaurant, String> {
  final RestaurantsRepository repository;

  GetRestaurantByIdUseCase(this.repository);

  @override
  Future<Either<Failure, Restaurant>> call(String id) async {
    return await repository.getRestaurantById(id);
  }
}

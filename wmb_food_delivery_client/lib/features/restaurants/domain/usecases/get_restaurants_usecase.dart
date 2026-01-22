import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/restaurant.dart';
import '../repositories/restaurants_repository.dart';

class GetRestaurantsUseCase
    implements UseCase<List<Restaurant>, RestaurantPageParams> {
  final RestaurantsRepository repository;

  GetRestaurantsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Restaurant>>> call(
    RestaurantPageParams params,
  ) async {
    return await repository.getRestaurants(params: params);
  }
}

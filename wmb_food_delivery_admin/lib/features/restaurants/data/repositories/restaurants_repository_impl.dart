import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/restaurant.dart';
import '../../domain/repositories/restaurants_repository.dart';
import '../datasources/restaurants_remote_data_source.dart';
import '../models/restaurant.dart';

class RestaurantsRepositoryImpl implements RestaurantsRepository {
  final RestaurantsRemoteDataSource remoteDataSource;

  RestaurantsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Restaurant>>> getRestaurants({
    required RestaurantPageParams params,
  }) async {
    try {
      final models = await remoteDataSource.getRestaurants(
        limit: params.limit,
        startAfterId: params.startAfterId,
      );
      return Right(models);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> getRestaurantById(String id) async {
    try {
      final model = await remoteDataSource.getRestaurantById(id);
      return Right(model);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> addRestaurant(Restaurant restaurant) async {
    try {
      final model = RestaurantModel(
        id: restaurant.id,
        name: restaurant.name,
        address: restaurant.address,
        phone: restaurant.phone,
        rating: restaurant.rating,
        cuisineType: restaurant.cuisineType,
        imageUrl: restaurant.imageUrl,
        createdAt: restaurant.createdAt,
      );
      await remoteDataSource.addRestaurant(model);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateRestaurant(Restaurant restaurant) async {
    try {
      final model = RestaurantModel(
        id: restaurant.id,
        name: restaurant.name,
        address: restaurant.address,
        phone: restaurant.phone,
        rating: restaurant.rating,
        cuisineType: restaurant.cuisineType,
        imageUrl: restaurant.imageUrl,
        createdAt: restaurant.createdAt,
      );
      await remoteDataSource.updateRestaurant(model);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteRestaurant(String id) async {
    try {
      await remoteDataSource.deleteRestaurant(id);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/reviews_repository.dart';
import '../datasources/reviews_remote_data_source.dart';

class ReviewsRepositoryImpl implements ReviewsRepository {
  final ReviewsRemoteDataSource remoteDataSource;

  ReviewsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<ReviewEntity>>> getRestaurantReviews(
    String restaurantId,
  ) async {
    try {
      final reviews = await remoteDataSource.getRestaurantReviews(restaurantId);
      return Right(reviews);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch reviews'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReview(
    String reviewId,
    String restaurantId,
  ) async {
    try {
      await remoteDataSource.deleteReview(reviewId, restaurantId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete review'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

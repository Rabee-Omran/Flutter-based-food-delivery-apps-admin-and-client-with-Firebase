import '../models/review_model.dart';

abstract class ReviewsRemoteDataSource {
  Future<List<ReviewModel>> getRestaurantReviews(String restaurantId);
  Future<void> deleteReview(String reviewId, String restaurantId);
}


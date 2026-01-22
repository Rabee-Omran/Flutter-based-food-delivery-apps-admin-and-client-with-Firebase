import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../models/review_model.dart';
import 'reviews_remote_data_source.dart';

class ReviewsRemoteDataSourceImpl implements ReviewsRemoteDataSource {
  final FirebaseFirestore firestore;

  ReviewsRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> submitReview(ReviewModel model) async {
    try {
      // Step 1: Create review and update order
      final batch = firestore.batch();

      // Create review document
      final reviewRef = firestore.collection('reviews').doc();
      batch.set(reviewRef, model.toJson());

      // Update order with hasReview flag
      final orderRef = firestore.collection('orders').doc(model.orderId);
      batch.update(orderRef, {
        'hasReview': true,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Commit the batch
      await batch.commit();

      // Step 2: Calculate and update restaurant rating
      await _updateRestaurantRating(model.restaurantId);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<void> _updateRestaurantRating(String restaurantId) async {
    try {
      // Fetch all reviews for this restaurant
      final reviewsSnapshot = await firestore
          .collection('reviews')
          .where('restaurantId', isEqualTo: restaurantId)
          .get();

      if (reviewsSnapshot.docs.isEmpty) {
        return;
      }

      // Calculate average rating
      final reviews = reviewsSnapshot.docs;
      final totalRating = reviews.fold<double>(
        0.0,
        (sumRate, doc) => sumRate + ((doc.data()['rating'] as int).toDouble()),
      );
      final averageRating = totalRating / reviews.length;
      final reviewCount = reviews.length;

      // Update restaurant document
      final restaurantRef = firestore
          .collection('restaurants')
          .doc(restaurantId);
      await restaurantRef.update({
        'rating': averageRating,
        'reviewCount': reviewCount,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ReviewModel>> getRestaurantReviews(String restaurantId) async {
    try {
      final querySnapshot = await firestore
          .collection('reviews')
          .where('restaurantId', isEqualTo: restaurantId)
          .get();

      // Fetch all reviews with their usernames
      final reviews = <ReviewModel>[];
      for (final doc in querySnapshot.docs) {
        final username = await _fetchUsername(doc.data()['userId'] as String);
        reviews.add(ReviewModel.fromSnapshot(doc, username));
      }

      // Sort by createdAt in memory (descending - newest first)
      reviews.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      return reviews;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<String> _fetchUsername(String userId) async {
    try {
      final doc = await firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        final data = doc.data();
        return data?['username'] ?? data?['fullName'] ?? 'User';
      }
      return 'User';
    } catch (e) {
      return 'User';
    }
  }

  @override
  Future<void> deleteReview(String reviewId, String restaurantId) async {
    try {
      // Delete review document
      await firestore.collection('reviews').doc(reviewId).delete();

      // Recalculate restaurant rating after deletion
      await _recalculateRestaurantRating(restaurantId);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<void> _recalculateRestaurantRating(String restaurantId) async {
    try {
      // Fetch remaining reviews
      final reviewsSnapshot = await firestore
          .collection('reviews')
          .where('restaurantId', isEqualTo: restaurantId)
          .get();

      final restaurantRef = firestore
          .collection('restaurants')
          .doc(restaurantId);

      // If no reviews left, set rating to 0
      if (reviewsSnapshot.docs.isEmpty) {
        await restaurantRef.update({
          'rating': 0.0,
          'reviewCount': 0,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return;
      }

      // Calculate new average rating
      final reviews = reviewsSnapshot.docs;
      final totalRating = reviews.fold<double>(
        0.0,
        (sumRate, doc) => sumRate + ((doc.data()['rating'] as int).toDouble()),
      );
      final averageRating = totalRating / reviews.length;

      await restaurantRef.update({
        'rating': averageRating,
        'reviewCount': reviews.length,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

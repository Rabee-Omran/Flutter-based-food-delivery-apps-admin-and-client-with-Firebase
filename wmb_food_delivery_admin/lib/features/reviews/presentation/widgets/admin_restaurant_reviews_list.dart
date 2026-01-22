import 'package:flutter/material.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/usecases/delete_review_usecase.dart';
import '../../domain/usecases/get_restaurant_reviews_usecase.dart';
import 'admin_review_card.dart';

class AdminRestaurantReviewsList extends StatefulWidget {
  final String restaurantId;

  const AdminRestaurantReviewsList({super.key, required this.restaurantId});

  @override
  State<AdminRestaurantReviewsList> createState() =>
      _AdminRestaurantReviewsListState();
}

class _AdminRestaurantReviewsListState
    extends State<AdminRestaurantReviewsList> {
  late Future<List<ReviewEntity>> _reviewsFuture;

  @override
  void initState() {
    super.initState();
    _reviewsFuture = _fetchReviews();
  }

  void _refreshReviews() {
    setState(() {
      _reviewsFuture = _fetchReviews();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ReviewEntity>>(
      future: _reviewsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: LoadingWidget());
        }

        if (snapshot.hasError) {
          return const Center(
            child: Text(
              'Error loading reviews',
              style: TextStyle(color: AppColors.error),
            ),
          );
        }

        final reviews = snapshot.data ?? [];

        if (reviews.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Icon(
                    Icons.rate_review_outlined,
                    size: 64,
                    color: AppColors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No reviews yet',
                    style: TextStyle(fontSize: 16, color: AppColors.grey[600]),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            return AdminReviewCard(
              review: reviews[index],
              onDelete: () => _deleteReview(reviews[index]),
            );
          },
        );
      },
    );
  }

  Future<List<ReviewEntity>> _fetchReviews() async {
    final useCase = sl<GetRestaurantReviewsUseCase>();
    final result = await useCase(
      GetRestaurantReviewsParams(restaurantId: widget.restaurantId),
    );

    return result.fold(
      (failure) {
        return [];
      },
      (reviews) {
        return reviews;
      },
    );
  }

  Future<void> _deleteReview(ReviewEntity review) async {
    final useCase = sl<DeleteReviewUseCase>();
    final result = await useCase(
      DeleteReviewParams(
        reviewId: review.id,
        restaurantId: review.restaurantId,
      ),
    );

    result.fold(
      (failure) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete review: ${failure.message}'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Review deleted successfully'),
              backgroundColor: AppColors.success,
            ),
          );
          _refreshReviews();
        }
      },
    );
  }
}

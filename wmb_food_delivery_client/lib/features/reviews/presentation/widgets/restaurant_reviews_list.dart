import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../bloc/review_bloc.dart';
import '../bloc/review_event.dart';
import '../bloc/review_state.dart';
import 'review_card.dart';

class RestaurantReviewsList extends StatefulWidget {
  final String restaurantId;

  const RestaurantReviewsList({super.key, required this.restaurantId});

  @override
  State<RestaurantReviewsList> createState() => _RestaurantReviewsListState();
}

class _RestaurantReviewsListState extends State<RestaurantReviewsList> {
  @override
  void initState() {
    super.initState();
    // Trigger fetching reviews when widget is initialized
    context.read<ReviewBloc>().add(
      RestaurantReviewsRequested(widget.restaurantId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      buildWhen: (previous, current) =>
          current is RestaurantReviewsLoading ||
          current is RestaurantReviewsLoaded ||
          current is RestaurantReviewsError,
      builder: (context, state) {
        if (state is RestaurantReviewsLoading) {
          return const Center(child: LoadingWidget());
        }

        if (state is RestaurantReviewsError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: AppColors.error),
            ),
          );
        }

        if (state is RestaurantReviewsLoaded) {
          final reviews = state.reviews;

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
                      context.l10n.noReviewsYet,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(vertical: 32),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              return ReviewCard(review: reviews[index]);
            },
          );
        }

        // Default/initial state
        return const SizedBox.shrink();
      },
    );
  }
}

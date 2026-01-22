import 'package:flutter/material.dart';

import '../../../../core/theme/color_schemes.dart';

class RatingStars extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onRatingChanged;
  final double size;

  const RatingStars({
    super.key,
    required this.rating,
    required this.onRatingChanged,
    this.size = 48.0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starRating = index + 1;
        return GestureDetector(
          onTap: () => onRatingChanged(starRating),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Icon(
              starRating <= rating ? Icons.star : Icons.star_border,
              size: size,
              color: starRating <= rating
                  ? AppColors.warning
                  : AppColors.textSecondary,
            ),
          ),
        );
      }),
    );
  }
}


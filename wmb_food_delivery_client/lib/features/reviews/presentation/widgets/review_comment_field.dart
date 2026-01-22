import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';

class ReviewCommentField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const ReviewCommentField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      maxLines: 5,
      maxLength: 300,
      decoration: InputDecoration(
        labelText: context.l10n.reviewComment,
        hintText: context.l10n.reviewCommentHint,
        alignLabelWithHint: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}


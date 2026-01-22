import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:wmb_food_delivery/core/widgets/loading_widget.dart';

import '../../core/theme/color_schemes.dart';

class AppImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;
  final BorderRadius? borderRadius;
  final String? tag;

  const AppImage({
    super.key,
    this.tag,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (imageUrl.isEmpty) {
      image = _buildErrorWidget();
    } else if (imageUrl.startsWith('http') || imageUrl.startsWith('https')) {
      image = Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildPlaceholder();
        },
        errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
      );
    } else {
      try {
        final Uint8List bytes = base64Decode(imageUrl);
        image = Image.memory(
          bytes,
          width: width,
          height: height,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
        );
      } catch (e) {
        image = Image.asset(
          imageUrl,
          width: width,
          height: height,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
        );
      }
    }

    Widget current = image;

    if (borderRadius != null) {
      current = ClipRRect(borderRadius: borderRadius!, child: current);
    }

    if (tag != null && tag!.isNotEmpty) {
      return Hero(tag: tag!, child: current);
    }

    return current;
  }

  Widget _buildPlaceholder() {
    return placeholder ??
        Container(
          width: width,
          height: height,
          color: AppColors.grey[200],
          child: const Center(child: LoadingWidget()),
        );
  }

  Widget _buildErrorWidget() {
    return errorWidget ??
        Container(
          width: width,
          height: height,
          color: AppColors.grey[200],
          child: const Icon(Icons.broken_image, color: AppColors.grey),
        );
  }
}

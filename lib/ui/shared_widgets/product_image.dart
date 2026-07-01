import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final child = imageUrl != null
        ? ImageOrSvg(
            imageUrl!,
            width: width,
            height: height,
            fit: fit,
          )
        : Image.asset(
            AppAssets.productPlaceholder,
            width: width,
            height: height,
            fit: fit,
          );

    if (borderRadius == BorderRadius.zero) return child;

    return ClipRRect(
      borderRadius: borderRadius,
      child: child,
    );
  }
}

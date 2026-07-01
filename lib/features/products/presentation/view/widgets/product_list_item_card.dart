import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/domain/entities/product_entity.dart';
import 'package:NexGard/ui/shared_widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProductListItemCard extends StatelessWidget {
  const ProductListItemCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  final ProductEntity product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = product.displayImageUrl;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(20),
        highlightColor: Colors.white.withAlpha(13),
        child: Ink(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1A2B4A).withAlpha(179),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withAlpha(15),
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: ProductImage(
                  imageUrl: imageUrl,
                  width: 72,
                  height: 72,
                ),
              ),
              const Gap(14),
              Expanded(
                child: Text(
                  product.name,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

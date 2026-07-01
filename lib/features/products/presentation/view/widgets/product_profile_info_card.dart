import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProductProfileInfoCard extends StatelessWidget {
  const ProductProfileInfoCard({
    super.key,
    required this.product,
  });

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final rows = <MapEntry<String, String>>[
      MapEntry('Product Name'.tr, product.name),
      if (product.strength != null && product.strength!.trim().isNotEmpty)
        MapEntry('Strength'.tr, product.strength!),
      if (product.suitableFor != null && product.suitableFor!.trim().isNotEmpty)
        MapEntry('For Dogs'.tr, product.suitableFor!),
      if (product.packContains != null && product.packContains!.trim().isNotEmpty)
        MapEntry('Pack Contains'.tr, product.packContains!),
      if (product.activeIngredient != null &&
          product.activeIngredient!.trim().isNotEmpty)
        MapEntry('Active Ingredient'.tr, product.activeIngredient!),
    ];

    if (rows.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2B4A).withAlpha(179),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withAlpha(15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Profile Information'.tr,
            style: AppFont.font16W600NearlyWhite.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(16),
          for (var i = 0; i < rows.length; i++) ...[
            _InfoRow(label: rows[i].key, value: rows[i].value),
            if (i < rows.length - 1) const Gap(12),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            label,
            style: AppFont.font14W500Grey2.copyWith(
              color: Colors.white.withAlpha(179),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppFont.font14W500Grey2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

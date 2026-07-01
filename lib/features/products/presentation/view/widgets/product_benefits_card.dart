import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/domain/entities/product_benefit_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProductBenefitsCard extends StatelessWidget {
  const ProductBenefitsCard({
    super.key,
    required this.benefits,
  });

  final List<ProductBenefitEntity> benefits;

  @override
  Widget build(BuildContext context) {
    if (benefits.isEmpty) return const SizedBox.shrink();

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
            'Benefits'.tr,
            style: AppFont.font16W600NearlyWhite.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(16),
          for (var i = 0; i < benefits.length; i++) ...[
            _BenefitItem(benefit: benefits[i]),
            if (i < benefits.length - 1) const Gap(16),
          ],
        ],
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  const _BenefitItem({required this.benefit});

  final ProductBenefitEntity benefit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          benefit.title,
          style: AppFont.font14W500Grey2.copyWith(
            color: Colors.white.withAlpha(179),
            fontWeight: FontWeight.w500,
          ),
        ),
        const Gap(6),
        Text(
          benefit.description,
          style: AppFont.font14W500Grey2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

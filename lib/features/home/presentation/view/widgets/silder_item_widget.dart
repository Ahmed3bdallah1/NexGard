import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';import '../../../../../../ui/shared_widgets/image_or_svg.dart';
import '../../../domain/entities/ad_entity.dart';

class SliderItem extends StatelessWidget {
  const SliderItem(
    this.item, {
    super.key,
  });

  final AdEntity item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: ImageOrSvg(
            item.image,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}

class SliderShimmerItem extends StatelessWidget {
  final double? size;
  const SliderShimmerItem({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: ShimmerEffect(
        enable: true,
        child: Container(
          height: size ?? 160,
          width: size,
          decoration: BoxDecoration(
            color: ShimmerColors.placeholder,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

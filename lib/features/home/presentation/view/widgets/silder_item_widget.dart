import 'package:NexGard/config/app_color.dart';
import 'package:NexGard/helper/responsive.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../../ui/shared_widgets/image_or_svg.dart';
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
      child: Shimmer.fromColors(
        baseColor: AppColor.black.withAlpha(23),
        highlightColor: Colors.grey.withAlpha(153),
        child: Container(
          height: size??160,
          width: size,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

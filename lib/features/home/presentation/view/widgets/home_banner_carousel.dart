import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';

import '../../../../../gen/assets.gen.dart';

class HomeBannerCarousel extends StatefulWidget {
  const HomeBannerCarousel({super.key});

  static final _teal = AppColor.primary;
  static const _itemCount = 3;

  @override
  State<HomeBannerCarousel> createState() => _HomeBannerCarouselState();
}

class _HomeBannerCarouselState extends State<HomeBannerCarousel> {
  final PageController _controller = PageController();
  final ValueNotifier<int> _index = ValueNotifier(1);

  @override
  void dispose() {
    _controller.dispose();
    _index.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 160,
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (i) => _index.value = i,
              itemCount: HomeBannerCarousel._itemCount,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Image.asset(
                    "assets/base/app_background.png",
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: ValueListenableBuilder<int>(
            valueListenable: _index,
            builder: (context, activeIndex, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(HomeBannerCarousel._itemCount, (i) {
                  final active = i == activeIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: active ? 28 : 8,
                    decoration: BoxDecoration(
                      color: active
                          ? HomeBannerCarousel._teal
                          : const Color(0xFFB8D9CC),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ],
    );
  }
}

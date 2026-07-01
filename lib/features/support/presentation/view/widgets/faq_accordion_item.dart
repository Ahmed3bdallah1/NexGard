import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/support/domain/entities/faq_item_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class FaqAccordionItem extends StatefulWidget {
  const FaqAccordionItem({
    super.key,
    required this.item,
  });

  final FaqItemEntity item;

  @override
  State<FaqAccordionItem> createState() => _FaqAccordionItemState();
}

class _FaqAccordionItemState extends State<FaqAccordionItem> {
  final ValueNotifier<bool> _expanded = ValueNotifier(false);

  @override
  void dispose() {
    _expanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _expanded,
      builder: (context, expanded, _) {
        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _expanded.value = !expanded,
            borderRadius: BorderRadius.circular(14),
            splashFactory: InkRipple.splashFactory,
            splashColor: Colors.white.withAlpha(20),
            highlightColor: Colors.white.withAlpha(13),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.item.questionKey.tr,
                          style: AppFont.font14W500Grey2.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Gap(8),
                      AnimatedRotation(
                        turns: expanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Colors.white.withAlpha(204),
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                  if (expanded) ...[
                    const Gap(12),
                    Text(
                      widget.item.answerKey.tr,
                      style: AppFont.font12w500Grey2.copyWith(
                        color: const Color(0xFF9098B4),
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

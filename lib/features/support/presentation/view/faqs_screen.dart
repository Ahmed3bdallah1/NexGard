import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/support/domain/entities/faq_item_entity.dart';
import 'package:NexGard/features/support/presentation/managers/faqs_screen_actions_mixin.dart';
import 'package:NexGard/features/support/presentation/view/widgets/faq_accordion_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class FaqsScreen extends ConsumerStatefulWidget {
  const FaqsScreen({super.key});

  @override
  ConsumerState<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends ConsumerState<FaqsScreen>
    with FaqsScreenActionsMixin<FaqsScreen> {
  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'FAQs',
              onBack: onBack,
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
                itemCount: kFaqItems.length,
                separatorBuilder: (_, __) => const Gap(12),
                itemBuilder: (context, index) {
                  return FaqAccordionItem(item: kFaqItems[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

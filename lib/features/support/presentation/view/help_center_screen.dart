import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/support/domain/entities/help_message_entity.dart';
import 'package:NexGard/features/support/presentation/managers/help_center_screen_actions_mixin.dart';
import 'package:NexGard/features/support/presentation/view/widgets/help_center_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class HelpCenterScreen extends ConsumerStatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  ConsumerState<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends ConsumerState<HelpCenterScreen>
    with HelpCenterScreenActionsMixin<HelpCenterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'Help Center',
              onBack: onBack,
            ),
            const Gap(16),
            const HelpCenterDateSeparator(),
            const Gap(20),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: kHelpCenterMessages.length,
                separatorBuilder: (_, __) => const Gap(12),
                itemBuilder: (context, index) {
                  return HelpCenterMessageBubble(
                    message: kHelpCenterMessages[index],
                  );
                },
              ),
            ),
            const HelpCenterInputBar(),
          ],
        ),
      ),
    );
  }
}

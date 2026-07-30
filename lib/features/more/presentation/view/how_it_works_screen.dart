import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/more/domain/entities/how_it_works_section_entity.dart';
import 'package:NexGard/features/more/presentation/managers/how_it_works_screen_actions_mixin.dart';
import 'package:NexGard/features/more/presentation/view/widgets/how_it_works_intro_card.dart';
import 'package:NexGard/features/more/presentation/view/widgets/how_it_works_section_card.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HowItWorksScreen extends ConsumerStatefulWidget {
  const HowItWorksScreen({super.key});

  @override
  ConsumerState<HowItWorksScreen> createState() => _HowItWorksScreenState();
}

class _HowItWorksScreenState extends ConsumerState<HowItWorksScreen>
    with HowItWorksScreenActionsMixin<HowItWorksScreen> {
  static const _sectionIcons = <IconData>[
    Icons.person_add_alt_1_rounded,
    Icons.manage_accounts_rounded,
    Icons.pets_rounded,
    Icons.home_outlined,
    Icons.qr_code_scanner_rounded,
    Icons.stars_rounded,
    Icons.card_giftcard_rounded,
    Icons.inventory_2_outlined,
    Icons.more_horiz_rounded,
    Icons.support_agent_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'How It Works',
              onBack: onBack,
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                    sliver: const SliverToBoxAdapter(
                      child: HowItWorksIntroCard(),
                    ),
                  ),
                  const SliverToBoxAdapter(child: Gap(20)),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        'hiw_steps_title'.tr,
                        style: AppFont.font16W600NearlyWhite.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: Gap(12)),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(20, 0, 20, bottomInset + 24),
                    sliver: SliverList.separated(
                      itemCount: kHowItWorksSections.length,
                      separatorBuilder: (_, __) => const Gap(12),
                      itemBuilder: (context, index) {
                        final section = kHowItWorksSections[index];
                        final icon = index < _sectionIcons.length
                            ? _sectionIcons[index]
                            : Icons.info_outline_rounded;
                        return HowItWorksSectionCard(
                          step: index + 1,
                          section: section,
                          icon: icon,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

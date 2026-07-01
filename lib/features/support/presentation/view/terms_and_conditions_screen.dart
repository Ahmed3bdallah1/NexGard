import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/support/presentation/managers/legal_screen_actions_mixin.dart';
import 'package:NexGard/features/support/presentation/view/widgets/legal_document_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class TermsAndConditionsScreen extends ConsumerStatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  ConsumerState<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState
    extends ConsumerState<TermsAndConditionsScreen>
    with LegalScreenActionsMixin<TermsAndConditionsScreen> {
  static const _sections = [
    ('terms_section_intro_title', 'terms_section_intro_body'),
    ('terms_section_account_title', 'terms_section_account_body'),
    ('terms_section_points_title', 'terms_section_points_body'),
    ('terms_section_rewards_title', 'terms_section_rewards_body'),
    ('terms_section_liability_title', 'terms_section_liability_body'),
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
              title: 'Terms & Conditions',
              onBack: onBack,
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
                itemCount: _sections.length,
                separatorBuilder: (_, __) => const Gap(16),
                itemBuilder: (context, index) {
                  final section = _sections[index];
                  return LegalDocumentSection(
                    titleKey: section.$1,
                    bodyKey: section.$2,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/support/presentation/managers/legal_screen_actions_mixin.dart';
import 'package:NexGard/features/support/presentation/view/widgets/legal_document_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class PrivacyPolicyScreen extends ConsumerStatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  ConsumerState<PrivacyPolicyScreen> createState() =>
      _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends ConsumerState<PrivacyPolicyScreen>
    with LegalScreenActionsMixin<PrivacyPolicyScreen> {
  static const _sections = [
    ('privacy_section_intro_title', 'privacy_section_intro_body'),
    ('privacy_section_collect_title', 'privacy_section_collect_body'),
    ('privacy_section_use_title', 'privacy_section_use_body'),
    ('privacy_section_share_title', 'privacy_section_share_body'),
    ('privacy_section_rights_title', 'privacy_section_rights_body'),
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
              title: 'Privacy Policy',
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

import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/features/pets/domain/entities/pet_entity.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_profile_info_card.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_terms_notice_card.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetDetailScreen extends StatelessWidget {
  const PetDetailScreen({
    super.key,
    required this.pet,
  });

  final PetEntity pet;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final imageUrl = pet.displayImageUrl;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: const ChatFab(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'Pet Details'.tr,
              onBack: () => Get.back(),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withAlpha(51),
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: imageUrl != null
                              ? ImageOrSvg(
                                  imageUrl,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                )
                              : ImageOrSvg(
                                  AppAssets.profile,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  isLocal: true,
                                ),
                        ),
                      ),
                    ),
                    const Gap(24),
                    PetProfileInfoCard(pet: pet),
                    const Gap(16),
                    const PetTermsNoticeCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

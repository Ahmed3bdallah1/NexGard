import 'package:NexGard/features/pets/presentation/view/add_pet_screen.dart';
import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/add_pet_button.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_profile_card.dart';
import 'package:NexGard/ui/shared_widgets/app_screen_header.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetsScreen extends StatelessWidget {
  const PetsScreen({super.key});

  static const _navReserve = 110.0;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: ChatFab(onTap: () {}),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverToBoxAdapter(
                child: AppScreenHeader(
                  title: 'My Pets'.tr,
                  subtitle: 'Manage your Pet profiles'.tr,
                  hasUnreadNotifications: true,
                  onNotificationTap: () {},
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(24)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final pet = _mockPets[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _mockPets.length - 1 ? 12 : 0,
                      ),
                      child: PetProfileCard(
                        name: pet.name,
                        species: pet.speciesKey.tr,
                        breed: pet.breedKey.tr,
                        age: pet.ageKey.tr,
                        weight: pet.weight,
                        avatarAsset: pet.avatarAsset,
                        onTap: () {},
                      ),
                    );
                  },
                  childCount: _mockPets.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(20)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: AddPetButton(
                  onTap: () => Get.to(() => const AddPetScreen()),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Gap(bottomInset + _navReserve + 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _MockPet {
  const _MockPet({
    required this.name,
    required this.speciesKey,
    required this.breedKey,
    required this.ageKey,
    required this.weight,
    required this.avatarAsset,
  });

  final String name;
  final String speciesKey;
  final String breedKey;
  final String ageKey;
  final String weight;
  final String avatarAsset;
}

const _mockPets = [
  _MockPet(
    name: 'Lossy',
    speciesKey: 'Cat',
    breedKey: 'Persian',
    ageKey: '3 years',
    weight: '4.5 kg',
    avatarAsset: AppAssets.profile,
  ),
  _MockPet(
    name: 'Max',
    speciesKey: 'Dog',
    breedKey: 'Golden Retriever',
    ageKey: '3 years',
    weight: '12.5 kg',
    avatarAsset: AppAssets.personal,
  ),
  _MockPet(
    name: 'Luna',
    speciesKey: 'Cat',
    breedKey: 'Siamese',
    ageKey: '2 years',
    weight: '3.8 kg',
    avatarAsset: AppAssets.profile,
  ),
];

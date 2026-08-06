import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/pets/presentation/managers/pets_provider.dart';
import 'package:NexGard/features/pets/presentation/view/add_pet_screen.dart';
import 'package:NexGard/features/pets/presentation/view/pet_detail_screen.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/add_pet_button.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_profile_card.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/app_screen_header.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/error_widget.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetsScreen extends ConsumerWidget {
  const PetsScreen({super.key});

  static const _navReserve = 110.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final petsAsync = ref.watch(petsListProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: const ChatFab(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColor.primary,
          backgroundColor: const Color(0xFF1A2B4A),
          onRefresh: () async {
            ref.invalidate(petsListProvider);
            await ref.read(petsListProvider.future);
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: AppScreenHeader(
                    title: 'My Pets'.tr,
                    subtitle: 'Manage your Pet profiles'.tr,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: Gap(24)),
              petsAsync.customWhen(
                ref: ref,
                refreshable: petsListProvider.future,
                skipLoadingOnRefresh: true,
                loading: () => const SliverToBoxAdapter(
                  child: _PetsListShimmer(),
                ),
                error: (err, trace) => SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverToBoxAdapter(
                    child: CustomErrorWidget(
                      stackTrace: trace,
                      object: err,
                      onRetry: () => ref.refresh(petsListProvider.future),
                    ),
                  ),
                ),
                data: (page) {
                  if (page.pets.isEmpty) {
                    return SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: Text(
                            'No pets found'.tr,
                            style: AppFont.font14W500Grey2.copyWith(
                              color: Colors.white.withAlpha(179),
                            ),
                          ),
                        ),
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final pet = page.pets[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index < page.pets.length - 1 ? 12 : 0,
                            ),
                            child: PetProfileCard(
                              pet: pet,
                              onTap: () =>
                                  Get.to(() => PetDetailScreen(pet: pet)),
                            ),
                          );
                        },
                        childCount: page.pets.length,
                      ),
                    ),
                  );
                },
              ),
              const SliverToBoxAdapter(child: Gap(20)),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: AddPetButton(
                    onTap: () async {
                      final added = await Get.to(() => const AddPetScreen());
                      if (added == true) {
                        ref.invalidate(petsListProvider);
                        await ref.read(petsListProvider.future);
                      }
                    },
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Gap(bottomInset + _navReserve + 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PetsListShimmer extends StatelessWidget {
  const _PetsListShimmer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.only(bottom: index < 2 ? 12 : 0),
            child: ShimmerEffect(
              enable: true,
              child: Container(
                height: 76,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2B4A),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

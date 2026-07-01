import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/points/presentation/managers/points_provider.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/rewards/domain/entities/reward_entity.dart';
import 'package:NexGard/features/rewards/presentation/managers/reward_detail_screen_actions_mixin.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/reward_detail_clinic_field.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/reward_detail_info_card.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RewardDetailScreen extends ConsumerStatefulWidget {
  const RewardDetailScreen({
    super.key,
    required this.reward,
  });

  final RewardEntity reward;

  @override
  ConsumerState<RewardDetailScreen> createState() => _RewardDetailScreenState();
}

class _RewardDetailScreenState extends ConsumerState<RewardDetailScreen>
    with RewardDetailScreenActionsMixin<RewardDetailScreen> {
  late final FormGroup _formGroup;
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _formGroup = FormGroup({
      'clinicId': FormControl<String>(
        validators: widget.reward.requiresClinic
            ? [Validators.required]
            : const [],
      ),
    });

    if (widget.reward.rewardClinics.length == 1) {
      _formGroup.control('clinicId').value =
          widget.reward.rewardClinics.first.clinicId;
    }
  }

  @override
  void dispose() {
    _isSubmitting.dispose();
    _formGroup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final walletAsync = ref.watch(pointsWalletProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final availablePoints = walletAsync.maybeWhen(
      data: (wallet) => wallet.availablePoints,
      orElse: () => 0,
    );
    final isLocked = widget.reward.isLockedForPoints(availablePoints);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: ChatFab(onTap: () {}),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'Reward Details',
              onBack: onBack,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
              child: ReactiveForm(
                formGroup: _formGroup,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A2B4A).withAlpha(204),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.navGiftOutlined,
                            width: 56,
                            height: 56,
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(24),
                    if (widget.reward.requiresClinic) ...[
                      RewardDetailClinicField(
                        clinics: widget.reward.rewardClinics,
                      ),
                      const Gap(16),
                    ],
                    if (isLocked) ...[
                      _InsufficientPointsBanner(
                        availablePoints: availablePoints,
                        requiredPoints: widget.reward.requiredPoints,
                      ),
                      const Gap(16),
                    ],
                    ReactiveFormConsumer(
                      builder: (context, form, _) {
                        final canRedeem = !isLocked &&
                            (!widget.reward.requiresClinic ||
                                form.control('clinicId').valid);

                        return ValueListenableBuilder<bool>(
                          valueListenable: _isSubmitting,
                          builder: (context, isSubmitting, _) {
                            return CustomFilledButton(
                              text: 'Redeem Reward'.tr,
                              height: 54,
                              radius: 12,
                              isValid: canRedeem,
                              isLoading: isSubmitting,
                              ignorePressOnNotValid: true,
                              onPressed: () => onRedeemReward(
                                reward: widget.reward,
                                formGroup: _formGroup,
                                isSubmitting: _isSubmitting,
                                availablePoints: availablePoints,
                              ),
                            );
                          },
                        );
                      },
                    ),
                    const Gap(20),
                    RewardDetailInfoCard(
                      title: 'Description',
                      body: widget.reward.description,
                    ),
                    if (widget.reward.description?.trim().isNotEmpty == true)
                      const Gap(16),
                    RewardDetailInfoCard(
                      title: 'Terms & Conditions',
                      body: widget.reward.termsLines.isEmpty
                          ? widget.reward.termsAndConditions
                          : null,
                      bullets: widget.reward.termsLines,
                    ),
                  ],
                ),
              ),
              ),
            ),
            walletAsync.customWhen(
              ref: ref,
              refreshable: pointsWalletProvider.future,
              loading: () => const SizedBox.shrink(),
              data: (wallet) => Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20, 12, 20, bottomInset + 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1528).withAlpha(230),
                  border: Border(
                    top: BorderSide(color: Colors.white.withAlpha(20)),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: AppColor.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.info_outline_rounded,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: AppFont.font12w500Grey2.copyWith(
                            color: Colors.white.withAlpha(204),
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(text: 'You have '.tr),
                            TextSpan(
                              text: '${wallet.availablePoints}',
                              style: AppFont.font12w500Grey2.copyWith(
                                color: AppColor.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(text: ' points available.'.tr),
                          ],
                        ),
                      ),
                    ),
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

class _InsufficientPointsBanner extends StatelessWidget {
  const _InsufficientPointsBanner({
    required this.availablePoints,
    required this.requiredPoints,
  });

  final int availablePoints;
  final int requiredPoints;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2B4A).withAlpha(179),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withAlpha(26),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppColor.primary,
            size: 20,
          ),
          const Gap(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You do not have enough points to redeem this reward.'.tr,
                  style: AppFont.font12w500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                const Gap(6),
                Text(
                  'reward_points_needed_message'
                      .tr
                      .replaceAll('%required', '$requiredPoints')
                      .replaceAll('%available', '$availablePoints'),
                  style: AppFont.font12w500Grey2.copyWith(
                    color: const Color(0xFF9098B4),
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

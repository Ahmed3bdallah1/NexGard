import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/onboarding/controller/onboarding_controller.dart';
import 'package:NexGard/features/onboarding/presentation/managers/onboard_screen_actions_mixin.dart';
import 'package:NexGard/features/onboarding/view/widgets/onboarding_hero_image.dart';
import 'package:NexGard/features/onboarding/view/widgets/onboarding_page_indicator.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OnboardScreen extends ConsumerStatefulWidget {
  const OnboardScreen({super.key});

  @override
  ConsumerState<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends ConsumerState<OnboardScreen>
    with OnboardScreenActionsMixin<OnboardScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _onNext() {
    final pages = ref.read(onboardListProvider);
    if (_currentPage >= pages.length - 1) {
      finishOnboardingAndGoLogin();
      return;
    }
    _goToPage(_currentPage + 1);
  }

  void _onBack() {
    if (_currentPage > 0) {
      _goToPage(_currentPage - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = ref.watch(onboardListProvider);
    final isLast = _currentPage >= pages.length - 1;
    final isMiddle = _currentPage == 1;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final model = pages[_currentPage];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (!isLast)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: skipOnboarding,
                  child: Text(
                    'Skip'.tr,
                    style: AppFont.font14W500Grey2.copyWith(
                      color: Colors.white.withAlpha(179),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
            else
              const Gap(48),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return OnboardingHeroImage(imagePath: page.image!);
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(24, 0, 24, 16 + bottomInset),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    (model.title ?? '').tr,
                    textAlign: TextAlign.center,
                    style: AppFont.font24w600White.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const Gap(12),
                  Text(
                    (model.subTitle ?? '').tr,
                    textAlign: TextAlign.center,
                    style: AppFont.font16W600Gray2.copyWith(
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withAlpha(217),
                      height: 1.5,
                    ),
                  ),
                  const Gap(24),
                  OnboardingPageIndicator(
                    count: pages.length,
                    activeIndex: _currentPage,
                  ),
                  const Gap(28),
                  if (isMiddle)
                    Row(
                      children: [
                        Expanded(
                          child: _OnboardingBackButton(onPressed: _onBack),
                        ),
                        const Gap(12),
                        Expanded(
                          child: CustomFilledButton(
                            text: 'Next'.tr,
                            textSize: 16,
                            radius: 16,
                            height: 54,
                            onPressed: _onNext,
                          ),
                        ),
                      ],
                    )
                  else
                    CustomFilledButton(
                      text: isLast ? 'Get Started'.tr : 'Next'.tr,
                      textSize: 16,
                      radius: 16,
                      height: 54,
                      onPressed: _onNext,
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

class _OnboardingBackButton extends StatelessWidget {
  const _OnboardingBackButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFF1A2B4A).withAlpha(179),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              'Back'.tr,
              style: AppFont.font16W700Black.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/auth/presentation/view/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../helper/responsive.dart';
import '../controller/onboarding_controller.dart';
import '../data/onboarding_model.dart';

const Color _kOnboardTeal = Color(0xFF1ABC9C);

const List<Color> _kOnboardButtonGradient = [
  Color(0xFF1E5CAE),
  Color(0xFF29C476),
];

const List<Color> _kNafathPrimaryGradient = [
  Color(0xFF1E5CAE),
  Color(0xFF29C476),
];

const Color _kNafathOutline = Color(0xFF29C476);

const Color _kLastCardBackground = Color(0xFFF3F5F6);

class OnboardScreen extends ConsumerStatefulWidget {
  const OnboardScreen({super.key});

  @override
  ConsumerState<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends ConsumerState<OnboardScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboardingAndGo(Widget page) async {
    await dataManager.setSecondTime();
    Get.offAll(() => page);
  }

  @override
  Widget build(BuildContext context) {
    responsiveInit(context);
    final pages = ref.watch(onboardListProvider);
    final isLast = _currentPage >= pages.length - 1;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) {
                  return _OnboardPageBackground(imagePath: pages[index].image!);
                },
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: _OnboardBottomCard(
                  model: pages[_currentPage],
                  pageCount: pages.length,
                  currentIndex: _currentPage,
                  onNext: () {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 320),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  onNafathLogin: () => _finishOnboardingAndGo(const LoginPage()),
                  onCreateAccount: () =>
                      _finishOnboardingAndGo(const RegisterPage()),
                  isLastPage: isLast,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardPageBackground extends StatelessWidget {
  const _OnboardPageBackground({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          imagePath,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.12),
                Colors.black.withValues(alpha: 0.28),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OnboardBottomCard extends StatelessWidget {
  const _OnboardBottomCard({
    required this.model,
    required this.pageCount,
    required this.currentIndex,
    required this.onNext,
    required this.onNafathLogin,
    required this.onCreateAccount,
    required this.isLastPage,
  });

  final OnboardModel model;
  final int pageCount;
  final int currentIndex;
  final VoidCallback onNext;
  final Future<void> Function() onNafathLogin;
  final Future<void> Function() onCreateAccount;
  final bool isLastPage;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(24, 28, 24, 20 + bottomInset),
        decoration: BoxDecoration(
          color: isLastPage ? _kLastCardBackground : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              model.title ?? '',
              textAlign: TextAlign.center,
              style: AppFont.font24w600Black.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            const Gap(12),
            Text(
              model.subTitle ?? '',
              textAlign: TextAlign.center,
              style: AppFont.font16W600Gray2.copyWith(
                fontWeight: FontWeight.w400,
                color: const Color(0xFF5C6366),
                height: 1.5,
              ),
            ),
            const Gap(24),
            Directionality(
              textDirection: TextDirection.ltr,
              child: _OnboardDots(
                count: pageCount,
                activeIndex: currentIndex,
              ),
            ),
            const Gap(28),
            if (isLastPage) ...[
              _NafathGradientButton(
                label: 'الدخول عبر نفاذ',
                onPressed: onNafathLogin,
              ),
              const Gap(12),
              _NafathOutlinedButton(
                label: 'انشاء حساب جديد',
                onPressed: onCreateAccount,
              ),
            ] else
              _GradientNextButton(
                label: 'التالي',
                onPressed: onNext,
              ),
          ],
        ),
      ),
    );
  }
}

/// Dots ordered so the active page reads left-to-right (last page → pill on the left).
class _OnboardDots extends StatelessWidget {
  const _OnboardDots({
    required this.count,
    required this.activeIndex,
  });

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (visualLeftIndex) {
        final pageIndex = count - 1 - visualLeftIndex;
        final active = pageIndex == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: active ? 28 : 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: active
                ? const LinearGradient(
                    colors: _kNafathPrimaryGradient,
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            color: active ? null : _kOnboardTeal.withValues(alpha: 0.75),
          ),
        );
      }),
    );
  }
}

class _GradientNextButton extends StatelessWidget {
  const _GradientNextButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            height: 54,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: _kOnboardButtonGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(
              child: Text(
                label,
                style: AppFont.font16W700Black.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NafathGradientButton extends StatelessWidget {
  const _NafathGradientButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final Future<void> Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onPressed(),
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            height: 54,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: _kNafathPrimaryGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(
              child: Text(
                label,
                style: AppFont.font16W700Black.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NafathOutlinedButton extends StatelessWidget {
  const _NafathOutlinedButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final Future<void> Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onPressed(),
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _kNafathOutline, width: 1.5),
          ),
          child: Center(
            child: Text(
              label,
              style: AppFont.font16W700Black.copyWith(
                color: _kNafathOutline,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

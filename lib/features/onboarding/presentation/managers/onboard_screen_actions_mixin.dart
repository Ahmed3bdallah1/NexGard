import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin OnboardScreenActionsMixin<T extends StatefulWidget> on State<T> {
  Future<void> finishOnboardingAndGoLogin() async {
    await dataManager.setSecondTime();
    Get.offAll(() => const LoginPage());
  }

  void skipOnboarding() {
    finishOnboardingAndGoLogin();
  }
}

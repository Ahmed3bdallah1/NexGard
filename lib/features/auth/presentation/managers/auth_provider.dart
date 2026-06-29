import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:NexGard/models/user_model.dart';
import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/features/auth/presentation/utils/phone_parts.dart';
import 'package:NexGard/features/auth/presentation/view/widgets/otp_bottom_sheet.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/root/presentation/view/root_view.dart';
import 'package:NexGard/features/auth/domain/use_cases/login_user_use_case.dart';
import 'package:NexGard/features/auth/domain/use_cases/register_user_use_case.dart';

final authNotifierProvider =
    StateNotifierProvider.autoDispose<AuthNotifier, bool>((ref) {
  return AuthNotifier(ref);
});

final isLoadingProvider = StateProvider.autoDispose<bool>((ref) => false);

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier(this.ref) : super(false);
  Ref ref;

  Future<void> requestLoginOtp(String phone) async {
    state = true;
    try {
      final res = await getIt<RequestLoginOtpUseCase>().call(phone);
      res.fold((l) => throw l, (_) {});
    } finally {
      state = false;
    }
  }

  Future<void> verifyLoginOtp(String phone, String code) async {
    state = true;

    try {
      final res = await getIt<VerifyLoginOtpUseCase>().call({
        'phone': phone,
        'code': code,
      });

      res.fold((l) => throw l, (r) async {
        await _saveAuthenticatedUser(r);
        Get.offAll(() => const RootView());
      });
    } finally {
      state = false;
    }
  }

  Future register(Map<String, dynamic> data) async {
    state = true;

    try {
      final res = await getIt<RegisterUserUseCase>().call(data);

      res.fold((l) {
        throw l;
      }, (r) async {
        await _handleRegisterResponse(r, data);
      });
    } finally {
      state = false;
    }
  }

  Future<void> verifyRegistrationOtp(String userId, String code) async {
    state = true;

    try {
      final res = await getIt<VerifyRegistrationOtpUseCase>().call({
        'userId': userId,
        'code': code,
      });

      res.fold((l) => throw l, (r) async {
        await _saveAuthenticatedUser(r);
        Get.offAll(() => const RootView());
      });
    } finally {
      state = false;
    }
  }

  Future<void> resendRegistrationOtp(String userId) async {
    final res = await getIt<ResendRegistrationOtpUseCase>().call(userId);

    res.fold((l) => throw l, (_) {});
  }

  Future<void> _handleRegisterResponse(
    UserAuthResponseModel user,
    Map<String, dynamic> data,
  ) async {
    if (user.data == null) return;

    if (user.data!.token != null && user.data!.user != null) {
      await _saveAuthenticatedUser(user);

      return Get.offAll(() => const RootView());
    }

    final registeredUser = user.data!.user;

    final phone = registeredUser?.phone ?? _phoneFromData(data);

    final userId = registeredUser?.id;

    if (phone == null || phone.isEmpty || userId == null) return;

    ref.read(otpCodeProvider.notifier).state = null;
    final phoneParts = parsePhoneParts(phone);
    final userIdString = userId.toString();

    await showModalBottomSheet<void>(
      context: Get.context!,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Consumer(
          builder: (context, ref, _) {
            return OTPBottomSheet(
              phoneNumber: phoneParts.phoneNumber,
              countryCode: phoneParts.countryCode,
              isLoading: ref.watch(authNotifierProvider),
              onVerify: (otp) async {
                Navigator.pop(sheetContext);
                await verifyRegistrationOtp(userIdString, otp);
              },
              onResend: () async {
                await resendRegistrationOtp(userIdString);
              },
            );
          },
        );
      },
    );
  }

  Future<void> _saveAuthenticatedUser(UserAuthResponseModel user) async {
    final userData = user.data;

    if (userData?.token == null || userData?.user == null) return;

    await dataManager.setToken(userData!.token!);

    if (userData.refreshToken != null) {
      await dataManager.setRefreshToken(userData.refreshToken!);
    }

    await dataManager.setUser(userData.user!);

    await dataManager.setUserRole('PATIENT');

    ref.read(userProvider.notifier).state = userData.user;
  }

  String? _phoneFromData(Map<String, dynamic> data) {
    final phone = data['phone'] ?? data['phoneNumber'];

    return phone?.toString();
  }
}

final fingerprintControllerProvider = StateProvider.autoDispose<bool>((ref) {
  return dataManager.getFingerprintEnabled();
});

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:NexGard/config/api_path.dart';
import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/core/service/user_socket_service.dart';
import 'package:NexGard/features/auth/domain/use_cases/login_user_use_case.dart';
import 'package:NexGard/features/auth/domain/use_cases/register_user_use_case.dart';
import 'package:NexGard/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:NexGard/features/auth/presentation/view/create_password.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/root/presentation/view/root_view.dart';
import 'package:NexGard/features/verify/data/data_sources/verification_data_source.dart';
import 'package:NexGard/features/verify/data/repositories/auth_verify_otp_repo_impl.dart';
import 'package:NexGard/features/verify/presentation/pages/verify_view.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/models/user_model.dart';
import 'package:NexGard/ui/ui.dart';
final authNotifierProvider =
    StateNotifierProvider.autoDispose<AuthNotifier, bool>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier(this.ref) : super(false);
  Ref ref;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = true;
    try {
      final res = await getIt<LoginUseCase>().call({
        'email': email,
        'password': password,
      });
      res.fold((l) => throw l, (r) async {
        await _saveAuthenticatedUser(r);
        Get.offAll(() => const RootView());
      });
    } finally {
      state = false;
    }
  }

  Future<void> register(Map<String, dynamic> data) async {
    state = true;
    try {
      final res = await getIt<RegisterUserUseCase>().call(data);
      res.fold((l) => throw l, (r) async {
        await _handleRegisterResponse(r, data);
      });
    } finally {
      state = false;
    }
  }

  Future<void> verifyRegistrationOtp({
    required String identifier,
    required String code,
  }) async {
    state = true;
    try {
      final res = await getIt<VerifyOtpUseCase>().call({
        'identifier': identifier,
        'code': code,
        'purpose': AuthOtpPurpose.verifyAccount,
      });

      res.fold((l) => throw l, (r) async {
        await UIHelper.showAlert(
          r.message ?? 'User verified successfully. Please login again.'.tr,
          type: DialogType.success,
        );
        Get.offAll(() => const LoginPage());
      });
    } finally {
      state = false;
    }
  }

  Future<void> resendRegistrationOtp(String identifier) async {
    final res = await getIt<ResendOtpUseCase>().call({
      'identifier': identifier,
      'purpose': AuthOtpPurpose.verifyAccount,
    });
    res.fold((l) => throw l, (_) {});
  }

  Future<void> forgotPassword(String identifier) async {
    state = true;
    try {
      final res = await getIt<ForgotPasswordUseCase>().call(identifier);
      res.fold((l) => throw l, (_) {
        ref.read(codeProvider.notifier).state = null;
        Get.to(
          () => VerifyView(
            repo: AuthVerifyOtpRepoImpl(
              dataSource: getIt<AuthVerifyOtpDataSource>(),
              sendTo: identifier,
              purpose: AuthOtpPurpose.resetPassword,
            ),
          ),
        );
      });
    } finally {
      state = false;
    }
  }

  Future<void> resendResetPasswordOtp(String identifier) async {
    final res = await getIt<ForgotPasswordUseCase>().call(identifier);
    res.fold((l) => throw l, (_) {});
  }

  Future<void> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {
    state = true;
    try {
      final res = await getIt<ResetPasswordUseCase>().call({
        'identifier': identifier,
        'code': code,
        'newPassword': newPassword,
      });
      res.fold((l) => throw l, (message) async {
        await UIHelper.showAlert(
          message ?? 'Password reset successfully'.tr,
          type: DialogType.success,
        );
        Get.offAll(() => const LoginPage());
      });
    } finally {
      state = false;
    }
  }

  void openCreatePassword({
    required String identifier,
    required String code,
  }) {
    Get.to(
      () => CreatePassword(
        identifier: identifier,
        code: code,
      ),
    );
  }

  Future<void> _handleRegisterResponse(
    UserAuthResponseModel response,
    Map<String, dynamic> data,
  ) async {
    if (response.data?.token != null && response.data?.user != null) {
      await _saveAuthenticatedUser(response);
      Get.offAll(() => const RootView());
      return;
    }

    final email =
        response.data?.user?.email ?? data['email']?.toString().trim();
    if (email == null || email.isEmpty) return;

    ref.read(codeProvider.notifier).state = null;

    Get.off(
      () => VerifyView(
        repo: AuthVerifyOtpRepoImpl(
          dataSource: getIt<AuthVerifyOtpDataSource>(),
          sendTo: email,
        ),
      ),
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
    if (userData.user!.id != null) {
      await dataManager.setId(userData.user!.id!);
    }
    await dataManager.setUserRole('USER');
    ref.read(userProvider.notifier).state = userData.user;

    final token = userData.token!;
    await getIt<UserSocketService>().connect(token);
  }
}

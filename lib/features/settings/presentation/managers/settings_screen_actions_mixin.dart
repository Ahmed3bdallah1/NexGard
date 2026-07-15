import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/core/service/user_socket_service.dart';
import 'package:NexGard/features/auth/domain/use_cases/login_user_use_case.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/notifications/presentation/view/notifications_screen.dart';
import 'package:NexGard/features/settings/presentation/view/widgets/delete_account_warning_sheet.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/shared_widgets/select_language_dialog.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin SettingsScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  ValueNotifier<int> get settingsRefreshNotifier;

  void onBack() => Get.back();

  void onLanguageTap(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const SelectLanguageDialog(),
    ).then((_) {
      if (mounted) settingsRefreshNotifier.value++;
    });
  }

  void onNotificationsTap() {
    Get.to(() => const NotificationsScreen());
  }

  void onPrivacyTap(BuildContext context) {
    UIHelper.showSnackBar('Privacy settings coming soon'.tr, context);
  }

  void onHelpTap(BuildContext context) {
    UIHelper.showSnackBar('Help and support coming soon'.tr, context);
  }

  void onDeleteAccountTap(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => DeleteAccountWarningSheet(
        onConfirm: () => submitAccountDeletion(sheetContext),
      ),
    );
  }

  Future<void> submitAccountDeletion(BuildContext sheetContext) async {
    final result = await getIt<DeleteAccountUseCase>().call();
    if (!mounted) return;

    await result.fold(
      (failure) async {
        UIHelper.showSnackBar(failure.message, context);
      },
      (_) async {
        await getIt<UserSocketService>().disconnect();
        await dataManager.removeLoggedUser();
        if (sheetContext.mounted) {
          Navigator.of(sheetContext).pop();
        }
        if (!mounted) return;
        Get.offAll(() => const LoginPage());
      },
    );
  }

  Future<void> onLogoutTap(BuildContext context) async {
    final confirmed = await UIHelper.showSelectableDialog(
      'Log out'.tr,
      'Cancel'.tr,
      'Log out'.tr,
      context: context,
    );

    if (confirmed != true || !context.mounted) return;

    final result = await getIt<LogOutUserUseCase>().call();
    result.fold(
      (_) => null,
      (_) => null,
    );
    await getIt<UserSocketService>().disconnect();
    await dataManager.removeLoggedUser();
    if (!context.mounted) return;
    Get.offAll(() => const LoginPage());
  }
}

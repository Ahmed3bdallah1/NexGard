import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class DeleteAccountWarningSheet extends StatefulWidget {
  const DeleteAccountWarningSheet({
    super.key,
    required this.onConfirm,
  });

  final Future<void> Function() onConfirm;

  @override
  State<DeleteAccountWarningSheet> createState() =>
      _DeleteAccountWarningSheetState();
}

class _DeleteAccountWarningSheetState extends State<DeleteAccountWarningSheet> {
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);

  @override
  void dispose() {
    _isSubmitting.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete() async {
    if (_isSubmitting.value) return;
    _isSubmitting.value = true;
    try {
      await widget.onConfirm();
    } finally {
      if (mounted) _isSubmitting.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      margin: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottomInset),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: Color(0xFFFFEBEE),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Color(0xFFE53935),
              size: 36,
            ),
          ),
          const Gap(20),
          Text(
            'Delete account'.tr,
            style: AppFont.font18W700Black,
          ),
          const Gap(8),
          Text(
            'Delete account warning message'.tr,
            textAlign: TextAlign.center,
            style: AppFont.font14W500Grey2.copyWith(
              color: const Color(0xFF757575),
              height: 1.5,
            ),
          ),
          const Gap(24),
          ValueListenableBuilder<bool>(
            valueListenable: _isSubmitting,
            builder: (context, isSubmitting, _) {
              return CustomFilledButton(
                onPressed: isSubmitting ? null : _confirmDelete,
                text: 'Confirm deletion'.tr,
                isLoading: isSubmitting,
                height: 48,
                color: const Color(0xFFE53935),
              );
            },
          ),
          const Gap(12),
          ValueListenableBuilder<bool>(
            valueListenable: _isSubmitting,
            builder: (context, isSubmitting, _) {
              return SizedBox(
                width: double.infinity,
                height: 48,
                child: TextButton(
                  onPressed: isSubmitting ? null : () => Navigator.of(context).pop(),
                  child: Text(
                    'Go back'.tr,
                    style: AppFont.font14W500Grey2.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

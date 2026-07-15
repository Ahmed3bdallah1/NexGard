import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class SupportChatInputBar extends StatelessWidget {
  const SupportChatInputBar({
    super.key,
    required this.formControlName,
    required this.onSend,
    required this.isSubmitting,
    this.enabled = true,
  });

  final String formControlName;
  final VoidCallback onSend;
  final bool isSubmitting;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(10, 12, 10, bottomInset + 6),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1528).withAlpha(230),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(
          top: BorderSide(color: Colors.white.withAlpha(20)),
        ),
      ),
      child: ReactiveFormConsumer(
        builder: (context, form, _) {
          final text =
              (form.control(formControlName).value as String?)?.trim() ?? '';
          final canSend = enabled && !isSubmitting && text.isNotEmpty;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2B4A),
                    gradient: AppColor.primaryGradient,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: ReactiveTextField<String>(
                    formControlName: formControlName,
                    maxLines: 4,
                    minLines: 1,
                    style: AppFont.font14W500Grey2.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Type a message'.tr,
                      hintStyle: AppFont.font14W500Grey2.copyWith(
                        color: const Color(0xFF9098B4),
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onSubmitted: canSend ? (_) => onSend() : null,
                  ),
                ),
              ),
              const Gap(10),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: canSend ? onSend : null,
                  borderRadius: BorderRadius.circular(24),
                  splashFactory: InkRipple.splashFactory,
                  splashColor: AppColor.primary.withAlpha(26),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: isSubmitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: LoadingWidget(),
                          )
                        : Icon(
                            Icons.send_rounded,
                            color: canSend
                                ? AppColor.primary
                                : AppColor.primary.withAlpha(102),
                            size: 22,
                          ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

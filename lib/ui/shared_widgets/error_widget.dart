import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../config/app_color.dart';
import '../../features/offline/widgets/reload_button.dart';

class CustomErrorWidget extends StatelessWidget {
  final Object? object;
  final StackTrace? stackTrace;
  final String? message;
  final Future Function()? onRetry;

  const CustomErrorWidget({
    super.key,
    this.object,
    this.stackTrace,
    this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final msg = message ?? object.toString();
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            msg,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColor.primaryWhite,
                ),
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const Gap(8),
            ReloadButton(
              onTap: onRetry,
              size: 18,
              color: AppColor.primaryWhite,
            ),
          ],
        ],
      ),
    );
  }
}

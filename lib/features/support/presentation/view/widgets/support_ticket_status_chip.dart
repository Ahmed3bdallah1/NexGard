import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportTicketStatusChip extends StatelessWidget {
  const SupportTicketStatusChip({
    super.key,
    required this.status,
  });

  final String status;

  @override
  Widget build(BuildContext context) {
    final normalized = status.trim().toUpperCase();
    final label = _labelFor(normalized);
    final colors = _colorsFor(normalized);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label.tr,
        style: AppFont.font12w500Grey2.copyWith(
          color: colors.foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _labelFor(String normalized) {
    switch (normalized) {
      case 'OPEN':
        return 'Open';
      case 'PENDING':
        return 'Pending';
      case 'CLOSED':
        return 'Closed';
      default:
        if (status.trim().isEmpty) return '';
        final lower = status.trim().toLowerCase();
        return lower[0].toUpperCase() + lower.substring(1);
    }
  }

  ({Color background, Color foreground}) _colorsFor(String normalized) {
    switch (normalized) {
      case 'OPEN':
        return (
          background: AppColor.primary.withAlpha(38),
          foreground: AppColor.primary,
        );
      case 'PENDING':
        return (
          background: AppColor.orange.withAlpha(38),
          foreground: AppColor.orange,
        );
      case 'CLOSED':
        return (
          background: Colors.white.withAlpha(20),
          foreground: Colors.white.withAlpha(179),
        );
      default:
        return (
          background: Colors.white.withAlpha(20),
          foreground: Colors.white.withAlpha(204),
        );
    }
  }
}

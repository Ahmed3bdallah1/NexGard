import 'package:NexGard/features/support/presentation/view/faqs_screen.dart';
import 'package:NexGard/features/support/presentation/view/help_center_screen.dart';
import 'package:NexGard/features/support/presentation/view/privacy_policy_screen.dart';
import 'package:NexGard/features/support/presentation/view/support_tickets_screen.dart';
import 'package:NexGard/features/support/presentation/view/terms_and_conditions_screen.dart';
import 'package:get/get.dart';

void openHelpCenter() => Get.to(() => const HelpCenterScreen());

void openSupportTickets() => Get.to(() => const SupportTicketsScreen());

void openFaqsScreen() => Get.to(() => const FaqsScreen());

void openPrivacyPolicyScreen() => Get.to(() => const PrivacyPolicyScreen());

void openTermsAndConditionsScreen() =>
    Get.to(() => const TermsAndConditionsScreen());

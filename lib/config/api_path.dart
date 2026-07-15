import 'package:NexGard/core/service/local_data_manager.dart';

import '../main.dart';

abstract class ApiPath {
  ApiPath._();
  final localData = getIt<LocalDataManager>();

  static const baseurl = 'https://nexgard.nodeteam.site/api/v1/';
  static const uploadPath = 'https://nexgard.nodeteam.site';
  static const sharePath = 'https://nexgard.nodeteam.site';

  static const register = 'auth/register';
  static const login = 'auth/login';
  static const verifyOtp = 'auth/verify-otp';
  static const resendOtp = 'auth/resend-otp';
  static const logout = 'auth/logout';
  static const me = 'auth/me';
  static const forgotPassword = 'auth/forgot-password';
  static const resetPassword = 'auth/reset-password';
  static const changePassword = 'users/change-password';
  static const deleteAccount = 'users/delete-account';

  static const notifications = 'notifications';
  static String notificationRead(String id) => 'notifications/$id/read';
  static const notificationsReadAll = 'notifications/read-all';

  static const profile = 'users/profile';

  static const pets = 'pets';
  static const petTypes = 'pets/types';

  static const products = 'products';
  static String productDetail(String id) => 'products/$id';

  static const clinics = 'clinics';
  static const doctors = 'doctors';

  static const pointsWallet = 'points/wallet';
  static const pointsTransactionHistory = 'points/transactions';

  static const stores = 'stores';

  static const rewards = 'rewards';
  static String rewardRedeem(String id) => 'rewards/$id/redeem';
  static String rewardRedeemConfirm(String id) => 'rewards/$id/redeem/confirm';

  static const scansValidate = 'scans/validate';
  static const scansComplete = 'scans/complete';
  static const scansHistory = 'scans/history';

  static const supportConversations = 'support/conversations';
  static String supportConversationMessages(String conversationId) =>
      'support/conversations/$conversationId/messages';

  static const services = 'products';

  static const socketUrl = 'https://nexgard.nodeteam.site';
  static const agoraAppId = '644eba8bc5d34669b9214629e6c56c9f';
}

abstract class AuthOtpPurpose {
  static const verifyAccount = 'VERIFY_ACCOUNT';
  static const resetPassword = 'RESET_PASSWORD';
}

import 'package:NexGard/core/service/local_data_manager.dart';

import '../main.dart';

abstract class ApiPath {
  ApiPath._();
  final localData = getIt<LocalDataManager>();

  static const baseurl = 'https://caregate.nodeteam.site/api/v1/';
  static const uploadPath = 'https://caregate.nodeteam.site/api/v1/';
  static const sharePath = 'https://caregate.nodeteam.site';

  static const register = 'patient/auth/register';
  static const login = 'patient/auth/login';
  static const loginVerifyOtp = 'patient/auth/login/verify-otp';
  static const verifyOtp = 'patient/auth/verify-otp';
  static const resendOtp = 'patient/auth/resend-otp';
  static const logout = 'patient/auth/logout';
  static const deleteAccount = 'patient/auth/account';
  static const refreshToken = 'patient/auth/refresh-token';
  static const me = 'patient/auth/me';
  static const forgotPassword = 'patient/auth/forgot-password';
  static const resetPassword = 'patient/auth/reset-password';
  static const changePassword = 'patient/auth/change-password';

  static const notifications = 'patient/notifications';
  static String notificationRead(int id) => 'patient/notifications/$id/read';
  static const notificationsReadAll = 'patient/notifications/read-all';

  static const familyMembers = 'patient/family-members';
  static String familyMember(int id) => 'patient/family-members/$id';

  static const profile = 'patient/profile';

  static const specializations = 'patient/specializations';
  static String specialization(int id) => 'patient/specializations/$id';
  static String specializationDoctors(int id) =>
      'patient/specializations/$id/doctors';
  static const doctorsSearch = 'patient/doctors/search';
  static String doctor(int id) => 'patient/doctors/$id';
  static const services = 'patient/services';

  static const medicalCatalogChronicDiseases =
      'patient/medical-catalog/chronic-diseases';
  static const medicalCatalogMedications =
      'patient/medical-catalog/medications';
  static const medicalCatalogAllergies = 'patient/medical-catalog/allergies';

  static const medicalProfile = 'patient/medical-profile';
  static String medicalProfileChronicDisease(int id) =>
      'patient/medical-profile/chronic-diseases/$id';
  static String medicalProfileMedication(int id) =>
      'patient/medical-profile/medications/$id';
  static const medicalFiles = 'patient/files';

  static const insurances = 'patient/insurances';
  static const insuranceProviders = 'patient/insurances/providers';

  static const reports = 'patient/reports';
  static String report(int id) => 'patient/reports/$id';
  static String reportPdf(int id) => 'patient/reports/$id/pdf';
  static const prescriptions = 'patient/prescriptions';
  static String prescription(int id) => 'patient/prescriptions/$id';
  static String prescriptionPdf(int id) => 'patient/prescriptions/$id/pdf';
  static const xrays = 'patient/x-rays';
  static String xray(int id) => 'patient/x-rays/$id';
  static String xrayPdf(int id) => 'patient/x-rays/$id/pdf';
  static const medicalTimeline = 'patient/medical-timeline';

  static const upcomingAppointments = 'patient/appointments/upcoming';
  static const appointments = 'patient/appointments';
  static String appointment(int id) => 'patient/appointments/$id';
  static String appointmentCancel(int id) => 'patient/appointments/$id/cancel';
  static String appointmentReschedule(int id) =>
      'patient/appointments/$id/reschedule';
  static String appointmentStart(int id) => 'patient/appointments/$id/start';

  static const socketUrl = 'https://caregate.nodeteam.site';
  static const agoraAppId = '644eba8bc5d34669b9214629e6c56c9f';

  static const homeServices = 'patient/home-services';
  static String homeService(int id) => 'patient/home-services/$id';
  static String homeServiceCancel(int id) => 'patient/home-services/$id/cancel';
  static const paymentsInitiate = 'patient/payments/initiate';
}

abstract class AuthOtpPurpose {
  static const verification = 'verification';
  static const passwordReset = 'password_reset';
}

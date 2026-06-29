import 'package:NexGard/core/service/theme_service/theme_service.dart';
import 'package:NexGard/features/auth/data/data_sources/auth_data_source.dart';
import 'package:NexGard/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:NexGard/features/auth/domain/repositories/auth_repo.dart';
import 'package:NexGard/features/auth/domain/use_cases/login_user_use_case.dart';
import 'package:NexGard/features/auth/domain/use_cases/register_user_use_case.dart';
import 'package:NexGard/features/home/data/data_source/ads_data_source.dart';
import 'package:NexGard/features/home/data/data_source/services_data_source.dart';
import 'package:NexGard/features/home/data/repostories/services_repo_impl.dart';
import 'package:NexGard/features/home/domain/repositories/services_repo.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_services_use_case.dart';
import 'package:NexGard/features/home/data/data_source/partners_and_testmonial_data_source.dart';
import 'package:NexGard/features/home/data/repostories/ads_repo_imp.dart';
import 'package:NexGard/features/home/data/repostories/partner_repo_imp.dart';
import 'package:NexGard/features/home/domain/repositories/ads_repo.dart';
import 'package:NexGard/features/home/domain/repositories/partner_repo.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_ads_use_case.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_partner_use_case.dart';
import 'package:NexGard/features/family_members/data/data_source/family_members_data_source.dart';
import 'package:NexGard/features/family_members/data/repositories/family_members_repo_impl.dart';
import 'package:NexGard/features/family_members/domain/repositories/family_members_repo.dart';
import 'package:NexGard/features/family_members/domain/use_cases/family_members_use_cases.dart';
import 'package:NexGard/features/notifications/data/data_source/notifications_data_source.dart';
import 'package:NexGard/features/notifications/data/repositories/notifications_repo_impl.dart';
import 'package:NexGard/features/notifications/domain/repositories/notifications_repo.dart';
import 'package:NexGard/features/notifications/domain/use_cases/notifications_use_cases.dart';
import 'package:NexGard/features/doctors/data/data_source/doctors_data_source.dart';
import 'package:NexGard/features/doctors/data/repositories/doctors_repo_impl.dart';
import 'package:NexGard/features/doctors/domain/repositories/doctors_repo.dart';
import 'package:NexGard/features/doctors/domain/use_cases/doctors_use_cases.dart';
import 'package:NexGard/features/medical_catalog/data/data_source/medical_catalog_data_source.dart';
import 'package:NexGard/features/medical_catalog/data/repositories/medical_catalog_repo_impl.dart';
import 'package:NexGard/features/medical_catalog/domain/repositories/medical_catalog_repo.dart';
import 'package:NexGard/features/medical_catalog/domain/use_cases/medical_catalog_use_cases.dart';
import 'package:NexGard/features/medical_profile/data/data_source/medical_files_data_source.dart';
import 'package:NexGard/features/medical_profile/data/data_source/medical_profile_data_source.dart';
import 'package:NexGard/features/medical_profile/data/repositories/medical_profile_repo_impl.dart';
import 'package:NexGard/features/medical_profile/domain/repositories/medical_profile_repo.dart';
import 'package:NexGard/features/medical_profile/domain/use_cases/medical_profile_use_cases.dart';
import 'package:NexGard/features/specializations/data/data_source/specializations_data_source.dart';
import 'package:NexGard/features/specializations/data/repositories/specializations_repo_impl.dart';
import 'package:NexGard/features/specializations/domain/repositories/specializations_repo.dart';
import 'package:NexGard/features/specializations/domain/use_cases/specializations_use_cases.dart';
import 'package:NexGard/features/insurances/data/data_source/insurances_data_source.dart';
import 'package:NexGard/features/insurances/data/repositories/insurances_repo_impl.dart';
import 'package:NexGard/features/insurances/domain/repositories/insurances_repo.dart';
import 'package:NexGard/features/insurances/domain/use_cases/insurances_use_cases.dart';
import 'package:NexGard/features/appointments/data/data_source/appointments_data_source.dart';
import 'package:NexGard/features/appointments/data/repositories/appointments_repo_impl.dart';
import 'package:NexGard/features/appointments/domain/repositories/appointments_repo.dart';
import 'package:NexGard/features/appointments/domain/use_cases/appointments_use_cases.dart';
import 'package:NexGard/features/home_services/data/data_source/home_services_data_source.dart';
import 'package:NexGard/features/home_services/data/repositories/home_services_repo_impl.dart';
import 'package:NexGard/features/home_services/domain/repositories/home_services_repo.dart';
import 'package:NexGard/features/home_services/domain/use_cases/home_services_use_cases.dart';
import 'package:NexGard/features/remote_appointment/data/data_source/remote_appointment_data_source.dart';
import 'package:NexGard/features/remote_appointment/data/repo/remote_appointment_repo_imp.dart';
import 'package:NexGard/features/remote_appointment/domain/repo/remote_appointment_repo.dart';
import 'package:NexGard/features/remote_appointment/domain/use_case/start_remote_appointment_use_case.dart';
import 'package:NexGard/features/my_records/data/data_source/records_data_source.dart';
import 'package:NexGard/features/my_records/data/repositories/records_repo_impl.dart';
import 'package:NexGard/features/my_records/domain/repositories/records_repo.dart';
import 'package:NexGard/features/my_records/domain/use_cases/records_use_cases.dart';
import 'package:NexGard/features/profile/data/data_source/profile_data_source.dart';
import 'package:NexGard/features/profile/data/repositories/profile_repo_impl.dart';
import 'package:NexGard/features/profile/domain/repositories/profile_repo.dart';
import 'package:NexGard/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:NexGard/features/verify/data/data_sources/verification_data_source.dart';
import 'package:NexGard/features/verify/data/repositories/forget_verify_repo_impl.dart';
import 'package:NexGard/features/verify/data/repositories/verify_repo_impl.dart';
import 'package:NexGard/features/verify/domain/repositories/verification_repo.dart';
import 'package:flutter_firebase_chat/flutter_firebase_chat.dart' hide getIt;
import 'package:local_auth/local_auth.dart';

import 'core/service/attachment_file_service.dart';
import 'core/service/chat_socket_service.dart';
import 'core/service/image_picker_cropper.dart';
import 'core/service/local_data_manager.dart';
import 'core/service/localization_service/localization_service.dart';
import 'core/service/webservice/dio_helper.dart';
import 'main.dart';

Future setupLocator() async {
  // DATABASE
  getIt.registerSingleton<LocalDataManager>(
      await GetStorageManagerImpl().init());

  // CHAT (registers the chat package's own LocalDataManager in GetIt)
  await flutterFirebaseChatLocator();

  // NETWORK
  getIt.registerSingleton<ApiService>(ApiService());

  // LOCALIZATION
  getIt.registerSingleton<LocaleService>(
      LocaleService(getIt<LocalDataManager>()));

  ApiService.init();

  // THEME
  getIt
      .registerSingleton<ThemeService>(ThemeService(getIt<LocalDataManager>()));

  // IMAGE PICKER
  getIt.registerLazySingleton<ImagePickerService>(
      () => ImagePickerServiceImpl());

  getIt.registerLazySingleton<AttachmentFileService>(
      () => AttachmentFileService());

  getIt.registerLazySingleton<LocalAuthentication>(() => LocalAuthentication());

  /// Verification
  getIt.registerLazySingleton<AuthVerifyOtpDataSource>(
      () => AuthVerifyOtpDataSourceImpl(getIt<ApiService>()));

  getIt.registerLazySingleton<VerificationDataSource>(
      () => VerifiyDataSourceImpl(getIt<ApiService>()));

  getIt.registerLazySingleton<VerificationDataSource>(
    instanceName: 'checkphone',
    () => CheckPhoneDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerFactoryParam<VerificationRepo, String, String?>(
    (sendTo, _) => VerifyRepoImpl(
      dataSource: getIt<VerificationDataSource>(),
      sendTo: sendTo,
    ),
  );

  getIt.registerFactoryParam<VerificationRepo, String, Map<String, dynamic>>(
    instanceName: 'checkphone',
    (sendTo, data) => CheckPhoneRepo(
      data: data,
      dataSource: getIt<VerificationDataSource>(instanceName: 'checkphone'),
      sendTo: sendTo,
    ),
  );

  /// Auth
  getIt.registerLazySingleton<AuthDataSource>(
      () => AuthDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<AuthRepo>(
      () => AuthRepoImpl(getIt<AuthDataSource>()));
  getIt.registerLazySingleton<RequestLoginOtpUseCase>(
      () => RequestLoginOtpUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<VerifyLoginOtpUseCase>(
      () => VerifyLoginOtpUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<VerifyRegistrationOtpUseCase>(
      () => VerifyRegistrationOtpUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<ResendRegistrationOtpUseCase>(
      () => ResendRegistrationOtpUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<RegisterUserUseCase>(
      () => RegisterUserUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<LogOutUserUseCase>(
      () => LogOutUserUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<DeleteAccountUseCase>(
      () => DeleteAccountUseCase(getIt<AuthRepo>()));

  /// Ads
  getIt.registerLazySingleton<AdsDataSource>(
      () => AdsDataSourceImp(apiService: getIt<ApiService>()));
  getIt.registerLazySingleton<AdsRepo>(
      () => AdsRepoImp(adsDataSource: getIt<AdsDataSource>()));
  getIt.registerLazySingleton<FetchAdsUseCase>(
      () => FetchAdsUseCase(adsRepo: getIt<AdsRepo>()));

  /// Services (quick actions)
  getIt.registerLazySingleton<ServicesDataSource>(
      () => ServicesDataSourceImp(apiService: getIt<ApiService>()));
  getIt.registerLazySingleton<ServicesRepo>(
      () => ServicesRepoImpl(dataSource: getIt<ServicesDataSource>()));
  getIt.registerLazySingleton<FetchServicesUseCase>(
      () => FetchServicesUseCase(repo: getIt<ServicesRepo>()));

  /// Partners and testimonials
  getIt.registerLazySingleton<PartnersAndTestimonialDataSource>(() =>
      PartnersAndTestimonialDataSourceImp(apiService: getIt<ApiService>()));
  getIt.registerLazySingleton<PartnerRepo>(() => PartnerRepoImp(
      partnerDataSource: getIt<PartnersAndTestimonialDataSource>()));
  getIt.registerLazySingleton<FetchPartnersUseCase>(
      () => FetchPartnersUseCase(partnerRepo: getIt<PartnerRepo>()));
  getIt.registerLazySingleton<FetchTestimonialsUseCase>(
      () => FetchTestimonialsUseCase(partnerRepo: getIt<PartnerRepo>()));

  /// Notifications
  getIt.registerLazySingleton<NotificationsDataSource>(
      () => NotificationsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<NotificationsRepo>(
      () => NotificationsRepoImpl(getIt<NotificationsDataSource>()));
  getIt.registerLazySingleton<FetchNotificationsUseCase>(
      () => FetchNotificationsUseCase(getIt<NotificationsRepo>()));
  getIt.registerLazySingleton<MarkNotificationReadUseCase>(
      () => MarkNotificationReadUseCase(getIt<NotificationsRepo>()));
  getIt.registerLazySingleton<MarkAllNotificationsReadUseCase>(
      () => MarkAllNotificationsReadUseCase(getIt<NotificationsRepo>()));

  /// Family members
  getIt.registerLazySingleton<FamilyMembersDataSource>(
      () => FamilyMembersDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<FamilyMembersRepo>(
      () => FamilyMembersRepoImpl(getIt<FamilyMembersDataSource>()));
  getIt.registerLazySingleton<FetchFamilyMembersUseCase>(
      () => FetchFamilyMembersUseCase(getIt<FamilyMembersRepo>()));
  getIt.registerLazySingleton<AddFamilyMemberUseCase>(
      () => AddFamilyMemberUseCase(getIt<FamilyMembersRepo>()));

  /// Profile
  getIt.registerLazySingleton<ProfileDataSource>(
      () => ProfileDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<ProfileRepo>(
      () => ProfileRepoImpl(getIt<ProfileDataSource>()));
  getIt.registerLazySingleton<GetProfileUseCase>(
      () => GetProfileUseCase(getIt<ProfileRepo>()));
  getIt.registerLazySingleton<UpdateProfileUseCase>(
      () => UpdateProfileUseCase(getIt<ProfileRepo>()));

  /// Specializations
  getIt.registerLazySingleton<SpecializationsDataSource>(
      () => SpecializationsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<SpecializationsRepo>(
      () => SpecializationsRepoImpl(getIt<SpecializationsDataSource>()));
  getIt.registerLazySingleton<FetchSpecializationsUseCase>(
      () => FetchSpecializationsUseCase(getIt<SpecializationsRepo>()));

  /// Doctors
  getIt.registerLazySingleton<DoctorsDataSource>(
      () => DoctorsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<DoctorsRepo>(
      () => DoctorsRepoImpl(getIt<DoctorsDataSource>()));
  getIt.registerLazySingleton<FetchDoctorsBySpecializationUseCase>(
      () => FetchDoctorsBySpecializationUseCase(getIt<DoctorsRepo>()));
  getIt.registerLazySingleton<FetchDoctorDetailUseCase>(
      () => FetchDoctorDetailUseCase(getIt<DoctorsRepo>()));
  getIt.registerLazySingleton<SearchDoctorsUseCase>(
      () => SearchDoctorsUseCase(getIt<DoctorsRepo>()));

  /// Medical catalog
  getIt.registerLazySingleton<MedicalCatalogDataSource>(
      () => MedicalCatalogDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<MedicalCatalogRepo>(
      () => MedicalCatalogRepoImpl(getIt<MedicalCatalogDataSource>()));
  getIt.registerLazySingleton<FetchChronicDiseasesUseCase>(
      () => FetchChronicDiseasesUseCase(getIt<MedicalCatalogRepo>()));
  getIt.registerLazySingleton<FetchMedicationsUseCase>(
      () => FetchMedicationsUseCase(getIt<MedicalCatalogRepo>()));
  getIt.registerLazySingleton<FetchAllergiesUseCase>(
      () => FetchAllergiesUseCase(getIt<MedicalCatalogRepo>()));

  /// Medical profile
  getIt.registerLazySingleton<MedicalProfileDataSource>(
      () => MedicalProfileDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<MedicalFilesDataSource>(
      () => MedicalFilesDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<MedicalProfileRepo>(
      () => MedicalProfileRepoImpl(
            profileDataSource: getIt<MedicalProfileDataSource>(),
            filesDataSource: getIt<MedicalFilesDataSource>(),
          ));
  getIt.registerLazySingleton<GetMedicalProfileUseCase>(
      () => GetMedicalProfileUseCase(getIt<MedicalProfileRepo>()));
  getIt.registerLazySingleton<AddChronicDiseaseUseCase>(
      () => AddChronicDiseaseUseCase(getIt<MedicalProfileRepo>()));
  getIt.registerLazySingleton<RemoveChronicDiseaseUseCase>(
      () => RemoveChronicDiseaseUseCase(getIt<MedicalProfileRepo>()));
  getIt.registerLazySingleton<AddMedicationUseCase>(
      () => AddMedicationUseCase(getIt<MedicalProfileRepo>()));
  getIt.registerLazySingleton<RemoveMedicationUseCase>(
      () => RemoveMedicationUseCase(getIt<MedicalProfileRepo>()));
  getIt.registerLazySingleton<FetchMedicalFilesUseCase>(
      () => FetchMedicalFilesUseCase(getIt<MedicalProfileRepo>()));
  getIt.registerLazySingleton<UploadMedicalFileUseCase>(
      () => UploadMedicalFileUseCase(getIt<MedicalProfileRepo>()));

  /// Insurances
  getIt.registerLazySingleton<InsurancesDataSource>(
      () => InsurancesDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<InsurancesRepo>(
      () => InsurancesRepoImpl(getIt<InsurancesDataSource>()));
  getIt.registerLazySingleton<FetchInsurancesUseCase>(
      () => FetchInsurancesUseCase(getIt<InsurancesRepo>()));
  getIt.registerLazySingleton<FetchInsuranceProvidersUseCase>(
      () => FetchInsuranceProvidersUseCase(getIt<InsurancesRepo>()));
  getIt.registerLazySingleton<AddInsuranceUseCase>(
      () => AddInsuranceUseCase(getIt<InsurancesRepo>()));

  /// Records
  getIt.registerLazySingleton<RecordsDataSource>(
      () => RecordsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<RecordsRepo>(
      () => RecordsRepoImpl(getIt<RecordsDataSource>()));
  getIt.registerLazySingleton<FetchRecordsUseCase>(
      () => FetchRecordsUseCase(getIt<RecordsRepo>()));
  getIt.registerLazySingleton<FetchReportDetailUseCase>(
      () => FetchReportDetailUseCase(getIt<RecordsRepo>()));
  getIt.registerLazySingleton<FetchPrescriptionDetailUseCase>(
      () => FetchPrescriptionDetailUseCase(getIt<RecordsRepo>()));
  getIt.registerLazySingleton<FetchXrayDetailUseCase>(
      () => FetchXrayDetailUseCase(getIt<RecordsRepo>()));

  /// Appointments
  getIt.registerLazySingleton<AppointmentsDataSource>(
      () => AppointmentsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<AppointmentsRepo>(
      () => AppointmentsRepoImpl(getIt<AppointmentsDataSource>()));
  getIt.registerLazySingleton<FetchUpcomingAppointmentsUseCase>(
      () => FetchUpcomingAppointmentsUseCase(getIt<AppointmentsRepo>()));
  getIt.registerLazySingleton<FetchAppointmentDetailUseCase>(
      () => FetchAppointmentDetailUseCase(getIt<AppointmentsRepo>()));
  getIt.registerLazySingleton<FetchAppointmentsUseCase>(
      () => FetchAppointmentsUseCase(getIt<AppointmentsRepo>()));
  getIt.registerLazySingleton<CreateAppointmentUseCase>(
      () => CreateAppointmentUseCase(getIt<AppointmentsRepo>()));
  getIt.registerLazySingleton<InitiateAppointmentPaymentUseCase>(
      () => InitiateAppointmentPaymentUseCase(getIt<AppointmentsRepo>()));
  getIt.registerLazySingleton<CancelAppointmentUseCase>(
      () => CancelAppointmentUseCase(getIt<AppointmentsRepo>()));
  getIt.registerLazySingleton<RescheduleAppointmentUseCase>(
      () => RescheduleAppointmentUseCase(getIt<AppointmentsRepo>()));

  /// Remote appointment (live call)
  getIt.registerLazySingleton<ChatSocketService>(() => ChatSocketService());
  getIt.registerLazySingleton<RemoteAppointmentDataSource>(
      () => RemoteAppointmentDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<RemoteAppointmentRepo>(
      () => RemoteAppointmentRepoImpl(getIt<RemoteAppointmentDataSource>()));
  getIt.registerLazySingleton<StartRemoteAppointmentUseCase>(
      () => StartRemoteAppointmentUseCase(getIt<RemoteAppointmentRepo>()));

  /// Home services
  getIt.registerLazySingleton<HomeServicesDataSource>(
      () => HomeServicesDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<HomeServicesRepo>(
      () => HomeServicesRepoImpl(getIt<HomeServicesDataSource>()));
  getIt.registerLazySingleton<FetchMyHomeServiceBookingsUseCase>(
      () => FetchMyHomeServiceBookingsUseCase(getIt<HomeServicesRepo>()));
  getIt.registerLazySingleton<CreateHomeServiceBookingUseCase>(
      () => CreateHomeServiceBookingUseCase(getIt<HomeServicesRepo>()));
  getIt.registerLazySingleton<InitiateHomeServicePaymentUseCase>(
      () => InitiateHomeServicePaymentUseCase(getIt<HomeServicesRepo>()));
}

import 'package:NexGard/core/service/theme_service/theme_service.dart';
import 'package:NexGard/core/service/user_socket_service.dart';
import 'package:NexGard/features/auth/data/data_sources/auth_data_source.dart';
import 'package:NexGard/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:NexGard/features/auth/domain/repositories/auth_repo.dart';
import 'package:NexGard/features/auth/domain/use_cases/login_user_use_case.dart';
import 'package:NexGard/features/auth/domain/use_cases/register_user_use_case.dart';
import 'package:NexGard/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:NexGard/features/home/data/data_source/ads_data_source.dart';
import 'package:NexGard/features/home/data/data_source/services_data_source.dart';
import 'package:NexGard/features/home/data/repostories/services_repo_impl.dart';
import 'package:NexGard/features/home/domain/repositories/services_repo.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_services_use_case.dart';
import 'package:NexGard/features/home/data/repostories/ads_repo_imp.dart';
import 'package:NexGard/features/home/domain/repositories/ads_repo.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_ads_use_case.dart';
import 'package:NexGard/features/pets/data/data_source/pets_data_source.dart';
import 'package:NexGard/features/pets/data/repositories/pets_repo_impl.dart';
import 'package:NexGard/features/pets/domain/repositories/pets_repo.dart';
import 'package:NexGard/features/pets/domain/use_case/pets_use_cases.dart';
import 'package:NexGard/features/products/data/data_source/products_data_source.dart';
import 'package:NexGard/features/products/data/repositories/products_repo_impl.dart';
import 'package:NexGard/features/products/domain/repositories/products_repo.dart';
import 'package:NexGard/features/products/domain/use_case/products_use_cases.dart';
import 'package:NexGard/features/clinics/data/data_source/clinics_data_source.dart';
import 'package:NexGard/features/clinics/data/repositories/clinics_repo_impl.dart';
import 'package:NexGard/features/clinics/domain/repositories/clinics_repo.dart';
import 'package:NexGard/features/clinics/domain/use_case/clinics_use_cases.dart';
import 'package:NexGard/features/points/data/data_source/points_data_source.dart';
import 'package:NexGard/features/points/data/repositories/points_repo_impl.dart';
import 'package:NexGard/features/points/domain/repositories/points_repo.dart';
import 'package:NexGard/features/points/domain/use_case/points_use_cases.dart';
import 'package:NexGard/features/stores/data/data_source/stores_data_source.dart';
import 'package:NexGard/features/stores/data/repositories/stores_repo_impl.dart';
import 'package:NexGard/features/stores/domain/repositories/stores_repo.dart';
import 'package:NexGard/features/stores/domain/use_case/stores_use_cases.dart';
import 'package:NexGard/features/scans/data/data_source/scans_data_source.dart';
import 'package:NexGard/features/scans/data/repositories/scans_repo_impl.dart';
import 'package:NexGard/features/scans/domain/repositories/scans_repo.dart';
import 'package:NexGard/features/scans/domain/use_case/scans_use_cases.dart';
import 'package:NexGard/features/rewards/data/data_source/rewards_data_source.dart';
import 'package:NexGard/features/rewards/data/repositories/rewards_repo_impl.dart';
import 'package:NexGard/features/rewards/domain/repositories/rewards_repo.dart';
import 'package:NexGard/features/rewards/domain/use_case/rewards_use_cases.dart';
import 'package:NexGard/features/rewards/presentation/managers/redeem_realtime_coordinator.dart';
import 'package:NexGard/features/support/data/data_source/support_data_source.dart';
import 'package:NexGard/features/support/data/repositories/support_repo_impl.dart';
import 'package:NexGard/features/support/domain/repositories/support_repo.dart';
import 'package:NexGard/features/support/domain/use_case/support_use_cases.dart';
import 'package:NexGard/features/notifications/data/data_source/notifications_data_source.dart';
import 'package:NexGard/features/notifications/data/repositories/notifications_repo_impl.dart';
import 'package:NexGard/features/notifications/domain/repositories/notifications_repo.dart';
import 'package:NexGard/features/notifications/domain/use_cases/notifications_use_cases.dart';
import 'package:NexGard/features/profile/data/data_source/profile_data_source.dart';
import 'package:NexGard/features/profile/data/repositories/profile_repo_impl.dart';
import 'package:NexGard/features/profile/domain/repositories/profile_repo.dart';
import 'package:NexGard/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:NexGard/features/verify/data/data_sources/verification_data_source.dart';
import 'package:NexGard/features/verify/data/repositories/forget_verify_repo_impl.dart';
import 'package:NexGard/features/verify/data/repositories/verify_repo_impl.dart';
import 'package:NexGard/features/verify/domain/repositories/verification_repo.dart';
import 'package:local_auth/local_auth.dart';

import 'core/service/image_picker_cropper.dart';
import 'core/service/local_data_manager.dart';
import 'core/service/localization_service/localization_service.dart';
import 'core/service/webservice/dio_helper.dart';
import 'main.dart';

Future setupLocator() async {
  // DATABASE
  getIt.registerSingleton<LocalDataManager>(
      await GetStorageManagerImpl().init());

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

  // getIt.registerLazySingleton<AttachmentFileService>(
  //     () => AttachmentFileService());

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
  getIt.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<VerifyOtpUseCase>(
      () => VerifyOtpUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<ResendOtpUseCase>(
      () => ResendOtpUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<RegisterUserUseCase>(
      () => RegisterUserUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<ForgotPasswordUseCase>(
      () => ForgotPasswordUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<ResetPasswordUseCase>(
      () => ResetPasswordUseCase(getIt<AuthRepo>()));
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

  /// Profile
  getIt.registerLazySingleton<ProfileDataSource>(
      () => ProfileDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<ProfileRepo>(
      () => ProfileRepoImpl(getIt<ProfileDataSource>()));
  getIt.registerLazySingleton<GetProfileUseCase>(
      () => GetProfileUseCase(getIt<ProfileRepo>()));
  getIt.registerLazySingleton<UpdateProfileUseCase>(
      () => UpdateProfileUseCase(getIt<ProfileRepo>()));

  /// Pets
  getIt.registerLazySingleton<PetsDataSource>(
      () => PetsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<PetsRepo>(
      () => PetsRepoImpl(getIt<PetsDataSource>()));
  getIt.registerLazySingleton<FetchPetTypesUseCase>(
      () => FetchPetTypesUseCase(getIt<PetsRepo>()));
  getIt.registerLazySingleton<FetchPetsUseCase>(
      () => FetchPetsUseCase(getIt<PetsRepo>()));
  getIt.registerLazySingleton<CreatePetUseCase>(
      () => CreatePetUseCase(getIt<PetsRepo>()));

  /// Products
  getIt.registerLazySingleton<ProductsDataSource>(
      () => ProductsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<ProductsRepo>(
      () => ProductsRepoImpl(getIt<ProductsDataSource>()));
  getIt.registerLazySingleton<FetchProductsUseCase>(
      () => FetchProductsUseCase(getIt<ProductsRepo>()));
  getIt.registerLazySingleton<FetchProductDetailUseCase>(
      () => FetchProductDetailUseCase(getIt<ProductsRepo>()));

  /// Clinics
  getIt.registerLazySingleton<ClinicsDataSource>(
      () => ClinicsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<ClinicsRepo>(
      () => ClinicsRepoImpl(getIt<ClinicsDataSource>()));
  getIt.registerLazySingleton<FetchClinicsUseCase>(
      () => FetchClinicsUseCase(getIt<ClinicsRepo>()));
  getIt.registerLazySingleton<FetchDoctorsUseCase>(
      () => FetchDoctorsUseCase(getIt<ClinicsRepo>()));

  /// Points
  getIt.registerLazySingleton<PointsDataSource>(
      () => PointsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<PointsRepo>(
      () => PointsRepoImpl(getIt<PointsDataSource>()));
  getIt.registerLazySingleton<FetchPointsWalletUseCase>(
      () => FetchPointsWalletUseCase(getIt<PointsRepo>()));
  getIt.registerLazySingleton<FetchPointsTransactionsUseCase>(
      () => FetchPointsTransactionsUseCase(getIt<PointsRepo>()));

  /// Stores
  getIt.registerLazySingleton<StoresDataSource>(
      () => StoresDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<StoresRepo>(
      () => StoresRepoImpl(getIt<StoresDataSource>()));
  getIt.registerLazySingleton<FetchStoresUseCase>(
      () => FetchStoresUseCase(getIt<StoresRepo>()));

  /// Scans
  getIt.registerLazySingleton<ScansDataSource>(
      () => ScansDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<ScansRepo>(
      () => ScansRepoImpl(getIt<ScansDataSource>()));
  getIt.registerLazySingleton<ValidateScanUseCase>(
      () => ValidateScanUseCase(getIt<ScansRepo>()));
  getIt.registerLazySingleton<CompleteScanUseCase>(
      () => CompleteScanUseCase(getIt<ScansRepo>()));
  getIt.registerLazySingleton<FetchScanHistoryUseCase>(
      () => FetchScanHistoryUseCase(getIt<ScansRepo>()));

  /// Rewards
  getIt.registerLazySingleton<RewardsDataSource>(
      () => RewardsDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<RewardsRepo>(
      () => RewardsRepoImpl(getIt<RewardsDataSource>()));
  getIt.registerLazySingleton<FetchRewardsUseCase>(
      () => FetchRewardsUseCase(getIt<RewardsRepo>()));
  getIt.registerLazySingleton<RedeemRewardUseCase>(
      () => RedeemRewardUseCase(getIt<RewardsRepo>()));
  getIt.registerLazySingleton<ConfirmRedeemUseCase>(
      () => ConfirmRedeemUseCase(getIt<RewardsRepo>()));

  getIt.registerLazySingleton<UserSocketService>(() => UserSocketService());
  getIt.registerLazySingleton<RedeemRealtimeCoordinator>(
      () => RedeemRealtimeCoordinator());

  /// Support
  getIt.registerLazySingleton<SupportDataSource>(
      () => SupportDataSourceImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<SupportRepo>(
      () => SupportRepoImpl(getIt<SupportDataSource>()));
  getIt.registerLazySingleton<FetchSupportConversationsUseCase>(
      () => FetchSupportConversationsUseCase(getIt<SupportRepo>()));
  getIt.registerLazySingleton<CreateSupportConversationUseCase>(
      () => CreateSupportConversationUseCase(getIt<SupportRepo>()));
  getIt.registerLazySingleton<FetchSupportMessagesUseCase>(
      () => FetchSupportMessagesUseCase(getIt<SupportRepo>()));
  getIt.registerLazySingleton<SendSupportMessageUseCase>(
      () => SendSupportMessageUseCase(getIt<SupportRepo>()));

  // /// Remote appointment (live call)
  // getIt.registerLazySingleton<ChatSocketService>(() => ChatSocketService());
}

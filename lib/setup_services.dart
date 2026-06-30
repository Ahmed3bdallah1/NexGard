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
import 'package:NexGard/features/home/data/repostories/ads_repo_imp.dart';
import 'package:NexGard/features/home/domain/repositories/ads_repo.dart';
import 'package:NexGard/features/home/domain/use_case/fetch_ads_use_case.dart';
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

  /// Remote appointment (live call)
  getIt.registerLazySingleton<ChatSocketService>(() => ChatSocketService());
}

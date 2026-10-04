import 'dart:io';

import 'package:NexGard/config/app_theme.dart';
import 'package:NexGard/config/slide_from_start_transition.dart';
import 'package:NexGard/setup_services.dart';
import 'package:NexGard/ui/shared_widgets/app_background.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'config/app_routes.dart';
import 'config/app_string.dart';
import 'config/app_translation.dart';
import 'config/constants.dart';
import 'core/enum/language.dart';
import 'core/service/localization_service/localization_service.dart';
import 'core/service/notifications_service.dart';
import 'features/offline/no_wifi.dart';
import 'features/splash/controllers/splash_controller.dart';
import 'features/splash/views/splash_view.dart';
import 'firebase_options.dart';
import 'helper/responsive.dart';

final GetIt getIt = GetIt.instance;

final ProviderContainer providerContainer = ProviderContainer(
  observers: [
    if (kDebugMode && Constants.loggerRiverPod) _Logger(),
  ],
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    setupLocator(),
    if (Platform.isAndroid || Platform.isIOS)
      Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      ),
    if (Platform.isAndroid || Platform.isIOS)
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ])
  ]);
  if (Platform.isAndroid || Platform.isIOS) {
    await setupNotification();
  }
  runApp(UncontrolledProviderScope(
    container: providerContainer,
    child: const MyApp(),
  ));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, ref) {
    responsiveInit(context);
    return ScreenUtilInit(
      fontSizeResolver: FontSizeResolvers.height,
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(375, 812),
      builder: (context, child) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: GetMaterialApp(
            supportedLocales: Language.values.map((e) => e.locale).toList(),
            customTransition: SlideFromStartTransition(),
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            translations: Translation(),
            debugShowCheckedModeBanner: false,
            builder: (context, widget) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.noScaling),
              child: Consumer(
                  child: widget,
                  builder: (context, ref, child) {
                    final hasConnection = ref.watch(isInternetOk);
                    return AppBackground(
                      child: AnnotatedRegion<SystemUiOverlayStyle>(
                        value: UIHelper.getSystemOverlayStyle(),
                        child: IndexedStack(
                          index: kDebugMode
                              ? 0
                              : hasConnection
                                  ? 0
                                  : 1,
                          children: [
                            child!,
                            const NoWifi(),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
            theme: getLightTheme(),
            darkTheme: getDarkTheme(),
            transitionDuration: Duration(milliseconds: 800),
            title: AppString.appName,
            locale: localeService.handleLocaleInMain,
            themeMode: ThemeMode.light,
            // initialRoute: '/',
            getPages: appRoutes,
            home: const SplashView(),
          ),
        );
      },
    );
  }
}

final class _Logger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    Logger().e(
      '''
{
  "provider": "${provider.name ?? provider.runtimeType}",
  "previousValue": "$previousValue",
  "newValue": "$newValue"
}''',
    );
  }
}

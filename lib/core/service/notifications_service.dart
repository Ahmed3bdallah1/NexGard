import 'dart:io';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../ui/ui.dart';
import 'local_data_manager.dart';

Future<bool> _hasApnsToken() async {
  if (!Platform.isIOS) return true;

  for (var attempt = 0; attempt < 8; attempt++) {
    final token = await FirebaseMessaging.instance.getAPNSToken();
    if (token != null) return true;
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  return false;
}

Future setupNotification() async {
  try {
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };

    await FirebaseMessaging.instance.requestPermission();
    if (await _hasApnsToken()) {
      await dataManager.setFCMToken(
        await FirebaseMessaging.instance.getToken(),
      );
    }
  } catch (_) {
    // APNs is unavailable until permission is granted, and on some simulators.
  } finally {
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    FirebaseMessaging.onMessage.listen(
      (RemoteMessage event) {
        UIHelper.showGlobalSnackBar(
          text: event.notification?.body,
          title: event.notification?.title,
          onTap: (j) {
            if (dataManager.getToken() != null &&
                dataManager.getUser() != null) {
              Get.toNamed("/");
            } else {
              if (event.data["type"] == "Product") {
                // Get.toNamed('/course/${event.data["id"]}',
                //     arguments: CourseModel.fromJson(event.data));
              } else {
                Get.toNamed("/");
              }
            }
          },
        );
      },
    );
  }
}

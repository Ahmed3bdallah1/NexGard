import 'package:NexGard/config/app_assets.dart';
import 'package:flutter/material.dart';

import 'onboarding_model.dart';

/// Full-screen onboarding art; replace paths if you add per-slide images.
const String _kOnboardImage = 'assets/base/onboarding_doctor.png';

List<OnboardModel> onboardList = [
  OnboardModel(
    'استشارة طبيب بسهولة',
'احجز جلسة صوت أو فيديو مع أطباء متخصصين، وشارك تقاريرك الطبية',
    AppAssets.on1,
  ),
  OnboardModel(
'خدمات طبية لحد باب بيتك',
'ممرضات، أطباء، وأشعة متنقلة… كل ده بيجيلك لغاية البيت بأمان وراحة.',
    AppAssets.on2,
  ),
  OnboardModel(
    'سجّل دخولك عبر نفاذ',
'لأمانك، Care Gate بيستخدم منصة النفاذ الوطني الموحد لتسجيل الدخول',
    AppAssets.on3,
  ),
];

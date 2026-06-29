import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/profile/presentation/utils/profile_display.dart';
import 'package:NexGard/gen/assets.gen.dart';
import 'package:NexGard/models/user_model.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.user,
  });

  final UserModel? user;

  static const _gradientTop = Color(0xFF2B6B91);
  static const _gradientBottom = Color(0xFF4CAF50);

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final avatarUrl = user?.avatarUrl;
    final ageGenderLine = profileAgeGenderLine(user);
    final useLocalAvatar =
        avatarUrl == null || avatarUrl.isEmpty || avatarUrl == 'null';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topPad + 20, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_gradientTop, _gradientBottom],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withAlpha(230),
                width: 2,
              ),
            ),
            child: ClipOval(
              child: ImageOrSvg(
                useLocalAvatar ? Assets.base.personal.path : avatarUrl,
                isLocal: useLocalAvatar,
                width: 96,
                height: 96,
                fit: BoxFit.cover,
                pickImageOnNull: !useLocalAvatar,
              ),
            ),
          ),
          const Gap(16),
          Text(
            profileDisplayName(user),
            textAlign: TextAlign.center,
            style: AppFont.font20W700White.copyWith(fontSize: 22),
          ),
          if (ageGenderLine != null) ...[
            const Gap(6),
            Text(
              ageGenderLine,
              textAlign: TextAlign.center,
              style: AppFont.font14W500Grey2.copyWith(
                color: Colors.white.withAlpha(235),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
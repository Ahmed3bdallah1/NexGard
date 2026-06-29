import 'package:NexGard/models/user_model.dart';
import 'package:get/get.dart';

String profileDisplayName(UserModel? user) {
  final raw = user?.fullName ?? '';
  if (raw.isEmpty) return 'Guest'.tr;
  return raw;
}

int? profileAgeFromDateOfBirth(String? dateOfBirth) {
  if (dateOfBirth == null || dateOfBirth.isEmpty) return null;
  try {
    final birth = DateTime.parse(dateOfBirth);
    final today = DateTime.now();
    var age = today.year - birth.year;
    if (today.month < birth.month ||
        (today.month == birth.month && today.day < birth.day)) {
      age--;
    }
    return age >= 0 ? age : null;
  } catch (_) {
    return null;
  }
}

String? profileGenderLabel(String? gender) {
  if (gender == null || gender.isEmpty || gender == 'null') return null;
  switch (gender.toUpperCase()) {
    case 'MALE':
    case 'M':
      return 'Male'.tr;
    case 'FEMALE':
    case 'F':
      return 'Female'.tr;
    default:
      return gender;
  }
}

String? profileAgeGenderLine(UserModel? user) {
  final parts = <String>[];
  final age = profileAgeFromDateOfBirth(user?.dateOfBirth);
  if (age != null) parts.add('$age ${'years'.tr}');
  final gender = profileGenderLabel(user?.gender);
  if (gender != null) parts.add(gender);
  if (parts.isEmpty) return null;
  return parts.join(' • ');
}

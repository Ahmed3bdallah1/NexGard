import 'package:NexGard/core/enum/country_code.dart';

class PhoneParts {
  final String countryCode;
  final String phoneNumber;

  const PhoneParts({
    required this.countryCode,
    required this.phoneNumber,
  });
}

PhoneParts parsePhoneParts(String phone) {
  final normalized = phone.trim();
  if (normalized.isEmpty) {
    return const PhoneParts(countryCode: '+965', phoneNumber: '');
  }

  final withPlus = normalized.startsWith('+') ? normalized : '+$normalized';
  final sortedCodes = CountryCode.values.toList()
    ..sort((a, b) => b.code.length.compareTo(a.code.length));

  for (final cc in sortedCodes) {
    if (withPlus.startsWith(cc.code)) {
      return PhoneParts(
        countryCode: cc.code,
        phoneNumber: withPlus.substring(cc.code.length),
      );
    }
  }

  return PhoneParts(
    countryCode: '+965',
    phoneNumber: withPlus.replaceFirst('+', ''),
  );
}

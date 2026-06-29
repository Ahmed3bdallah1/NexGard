import 'dart:ui';

enum Language {
  arabic(Locale('ar', 'US'), 'assets/base/egypt.svg'),
  english(Locale('en', 'US'), 'assets/base/england.svg');

  final Locale locale;
  final String flag;

  const Language(this.locale, this.flag);
}

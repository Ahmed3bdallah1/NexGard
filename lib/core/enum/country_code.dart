enum CountryCode {
  egypt('+20', 'EG', 'Egypt', 'assets/base/egypt.svg'),
  iraq('+964', 'IQ', 'Iraq', 'assets/base/kw.png'),
  kuwait('+965', 'KW', 'Kuwait', 'assets/base/kw.png'),
  saudiArabia('+966', 'SA', 'Saudi Arabia', 'assets/base/kw.png'),
  uae('+971', 'AE', 'UAE', 'assets/base/kw.png'),
  usa('+1', 'US', 'USA', 'assets/base/england.svg');

  final String code;
  final String isoCode;
  final String name;
  final String flagAsset;

  const CountryCode(this.code, this.isoCode, this.name, this.flagAsset);
}

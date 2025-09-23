import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';

class CurrencyFlag extends StatelessWidget {
  final String currencyCode;

  const CurrencyFlag({super.key, required this.currencyCode});

  String getCountryCode(String currency) {
    final map = {
      'EUR': 'EU',
      'USD': 'US',
      'BRL': 'BR',
      'GBP': 'GB',
      'JPY': 'JP',
      'CNY': 'CN',
    };
    return map[currency] ?? currency.substring(0, 2);
  }

  @override
  Widget build(BuildContext context) {
    final countryCode = getCountryCode(currencyCode);

    return CountryFlag.fromCountryCode(
      countryCode,
      theme: ImageTheme(width: 25, height: 25, shape: Circle()),
    );
  }
}

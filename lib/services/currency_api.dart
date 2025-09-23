import 'dart:convert';

import 'package:currency_converter/model/currency.dart';
import 'package:http/http.dart' as http;

class ExchangeService {
  final String baseUrl = 'https://api.frankfurter.app';

  Future<List<Currency>> fetchCurrencies() async {
    final response = await http.get(Uri.parse('$baseUrl/currencies'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      List<Currency> currencies = data.entries
          .map((entry) => Currency(code: entry.key, name: entry.value))
          .toList();
      return currencies;
    } else {
      throw Exception('Falha ao carregar moedas (${response.statusCode})');
    }
  }

  Future<double> convertCurrency({
    required String from,
    required String to,
    required double amount,
  }) async {
    final url = Uri.parse('$baseUrl/latest?amount=$amount&from=$from&to=$to');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      final double rate = (data['rates'][to] as num).toDouble();
      return rate;
    } else {
      throw Exception('Falha na conversão (${response.statusCode})');
    }
  }
}

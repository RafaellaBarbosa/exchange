import 'package:mobx/mobx.dart';

import '../model/currency.dart';
import '../services/currency_api.dart';

part 'exchange_store.g.dart';

class ExchangeStore = _ExchangeStore with _$ExchangeStore;

abstract class _ExchangeStore with Store {
  final ExchangeService _currencyService = ExchangeService();

  @observable
  ObservableList<Currency> currencies = ObservableList<Currency>();

  @observable
  String? fromCurrency;

  @observable
  String? toCurrency;

  @observable
  double? result;

  @observable
  bool loading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> fetchCurrencies() async {
    try {
      loading = true;
      errorMessage = null;
      final fetched = await _currencyService.fetchCurrencies();
      currencies = ObservableList.of(fetched);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      loading = false;
    }
  }

  @action
  Future<void> convertCurrency(double amount) async {
    if (fromCurrency == null || toCurrency == null) return;
    try {
      loading = true;
      errorMessage = null;
      final converted = await _currencyService.convertCurrency(
        from: fromCurrency!,
        to: toCurrency!,
        amount: amount,
      );
      result = converted;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      loading = false;
    }
  }
}

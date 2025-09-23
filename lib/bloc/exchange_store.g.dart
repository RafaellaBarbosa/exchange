// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExchangeStore on _ExchangeStore, Store {
  late final _$currenciesAtom = Atom(
    name: '_ExchangeStore.currencies',
    context: context,
  );

  @override
  ObservableList<Currency> get currencies {
    _$currenciesAtom.reportRead();
    return super.currencies;
  }

  @override
  set currencies(ObservableList<Currency> value) {
    _$currenciesAtom.reportWrite(value, super.currencies, () {
      super.currencies = value;
    });
  }

  late final _$fromCurrencyAtom = Atom(
    name: '_ExchangeStore.fromCurrency',
    context: context,
  );

  @override
  String? get fromCurrency {
    _$fromCurrencyAtom.reportRead();
    return super.fromCurrency;
  }

  @override
  set fromCurrency(String? value) {
    _$fromCurrencyAtom.reportWrite(value, super.fromCurrency, () {
      super.fromCurrency = value;
    });
  }

  late final _$toCurrencyAtom = Atom(
    name: '_ExchangeStore.toCurrency',
    context: context,
  );

  @override
  String? get toCurrency {
    _$toCurrencyAtom.reportRead();
    return super.toCurrency;
  }

  @override
  set toCurrency(String? value) {
    _$toCurrencyAtom.reportWrite(value, super.toCurrency, () {
      super.toCurrency = value;
    });
  }

  late final _$resultAtom = Atom(
    name: '_ExchangeStore.result',
    context: context,
  );

  @override
  double? get result {
    _$resultAtom.reportRead();
    return super.result;
  }

  @override
  set result(double? value) {
    _$resultAtom.reportWrite(value, super.result, () {
      super.result = value;
    });
  }

  late final _$loadingAtom = Atom(
    name: '_ExchangeStore.loading',
    context: context,
  );

  @override
  bool get loading {
    _$loadingAtom.reportRead();
    return super.loading;
  }

  @override
  set loading(bool value) {
    _$loadingAtom.reportWrite(value, super.loading, () {
      super.loading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_ExchangeStore.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$fetchCurrenciesAsyncAction = AsyncAction(
    '_ExchangeStore.fetchCurrencies',
    context: context,
  );

  @override
  Future<void> fetchCurrencies() {
    return _$fetchCurrenciesAsyncAction.run(() => super.fetchCurrencies());
  }

  late final _$convertCurrencyAsyncAction = AsyncAction(
    '_ExchangeStore.convertCurrency',
    context: context,
  );

  @override
  Future<void> convertCurrency(double amount) {
    return _$convertCurrencyAsyncAction.run(
      () => super.convertCurrency(amount),
    );
  }

  @override
  String toString() {
    return '''
currencies: ${currencies},
fromCurrency: ${fromCurrency},
toCurrency: ${toCurrency},
result: ${result},
loading: ${loading},
errorMessage: ${errorMessage}
    ''';
  }
}

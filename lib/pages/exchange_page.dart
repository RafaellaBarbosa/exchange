import 'package:currency_converter/bloc/exchange_store.dart';
import 'package:currency_converter/pages/widgets/currency_flag.dart';
import 'package:currency_converter/pages/widgets/header_component.dart';
import 'package:currency_converter/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class ExchangePage extends StatefulWidget {
  const ExchangePage({super.key});

  @override
  State<ExchangePage> createState() => _ExchangePageState();
}

class _ExchangePageState extends State<ExchangePage>
    with SingleTickerProviderStateMixin {
  final ExchangeStore store = ExchangeStore();
  final TextEditingController _amountController = TextEditingController();
  late final AnimationController _animationController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    store.fetchCurrencies();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _convert() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    if (amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Digite um valor válido")));
      return;
    }

    store.convertCurrency(amount);
    _animationController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray400,
      appBar: HeaderComponent(),
      body: Observer(
        builder: (_) {
          if (store.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (store.errorMessage != null) {
            return Center(child: Text("Erro: ${store.errorMessage}"));
          }

          if (store.currencies.isEmpty) {
            return const Center(child: Text("Nenhuma moeda encontrada."));
          }

          final currencies = store.currencies;
          store.fromCurrency ??= currencies.first.code;
          store.toCurrency ??= currencies.length > 1
              ? currencies[1].code
              : currencies.first.code;

          return Align(
            alignment: Alignment.topCenter,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Container(
                width: 360,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Conversor de Moedas',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Digite o valor e selecione as moedas',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    const SizedBox(height: 30),
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: "De",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.gray400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.purple),
                        ),
                      ),
                      initialValue: store.fromCurrency,
                      items: currencies
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.code,
                              child: Row(
                                children: [
                                  CurrencyFlag(currencyCode: c.code),
                                  const SizedBox(width: 8),
                                  Text("${c.code} + | ${c.name}"),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        store.fromCurrency = value ?? currencies.first.code;
                      },
                    ),
                    const SizedBox(height: 12),
                    const Icon(Icons.compare_arrows_rounded, size: 28),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      dropdownColor: AppColors.white,
                      decoration: InputDecoration(
                        labelText: "Para",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.gray400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.purple),
                        ),
                      ),
                      initialValue: store.toCurrency,
                      items: currencies
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.code,
                              child: Row(
                                children: [
                                  CurrencyFlag(currencyCode: c.code),
                                  const SizedBox(width: 8),
                                  Text("${c.code} + | ${c.name}"),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        store.toCurrency = value ?? currencies.first.code;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _amountController,
                      decoration: InputDecoration(
                        labelText: "Valor",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.gray400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.purple),
                        ),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                      ],
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                      ),
                      icon: const Icon(Icons.currency_exchange_outlined),
                      label: const Text(
                        "Converter",
                        style: TextStyle(fontSize: 16),
                      ),
                      onPressed: _convert,
                    ),
                    const SizedBox(height: 24),
                    if (store.result != null)
                      ScaleTransition(
                        scale: _scaleAnimation,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.purple.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.purple,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "${store.result} ",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.purple,
                                ),
                              ),
                              Text(
                                store.toCurrency ?? '',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

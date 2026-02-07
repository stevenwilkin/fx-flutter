import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../currency/currency_code.dart';
import '../currency/currency_meta.dart';
import '../data/settings.dart';

class ConfigurationScreen extends StatelessWidget {
  const ConfigurationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<Settings>();
    final selectedCodes = settings.getCurrencyCodes();
    final entries = currencyMeta.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuration'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          final CurrencyCode code = entry.key;
          final CurrencyMeta currency = entry.value;
          final bool isSelected = selectedCodes.contains(code);

          return GestureDetector(
            onTap: () {
              if (isSelected) {
                settings.removeCurrencyCode(code);
              } else {
                settings.addCurrencyCode(code);
              }
            },
            child: Container(
              color: isSelected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : null,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(currency.code),
                  const SizedBox(width: 16),
                  Text(currency.name),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

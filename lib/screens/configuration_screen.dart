import 'package:flutter/material.dart';

import '../currency/currency_meta.dart';

class ConfigurationScreen extends StatelessWidget {
  const ConfigurationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencies = currencyMeta.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuration'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: currencies.length,
        itemBuilder: (context, index) {
          final currency = currencies[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(currency.code),
                const SizedBox(width: 16),
                Text(currency.name),
              ],
            ),
          );
        },
      ),
    );
  }
}

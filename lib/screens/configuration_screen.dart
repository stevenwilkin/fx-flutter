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
          return ListTile(
            title: Text(currency.code),
            subtitle: Text(currency.name),
          );
        },
      ),
    );
  }
}

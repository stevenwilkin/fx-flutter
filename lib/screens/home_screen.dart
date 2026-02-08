import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fx/currency/currency_converter.dart';
import 'package:provider/provider.dart';

import '../currency/currency_meta.dart';
import '../data/settings.dart';
import 'configuration_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final selectedCodes = context.watch<Settings>().getCurrencyCodes();

    return Scaffold(
      appBar: AppBar(
        title: const Text('FX'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ConfigurationScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: selectedCodes.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = isSelected ? null : index;
              });
            },
            child: Container(
              color: isSelected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : null,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(selectedCodes[index].name),
                  const Spacer(),
                  if (isSelected)
                    Expanded(
                      child: TextField(
                        autofocus: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          prefixText:
                              currencyMeta[selectedCodes[index]]!.symbol,
                          hintText: context
                              .read<CurrencyConverter>()
                              .valueIn(selectedCodes[index])
                              .toStringAsFixed(
                                currencyMeta[selectedCodes[index]]!.precision,
                              ),
                        ),
                        onChanged: (value) {
                          context.read<CurrencyConverter>().setInput(
                            selectedCodes[index],
                            double.tryParse(value) ?? 0,
                          );
                          context.read<Settings>().setInputCurrency(
                            selectedCodes[index],
                          );
                          context.read<Settings>().setInputQuantity(
                            double.tryParse(value) ?? 0,
                          );
                        },
                      ),
                    )
                  else
                    Text(
                      '${currencyMeta[selectedCodes[index]]!.symbol} ${context.read<CurrencyConverter>().valueIn(selectedCodes[index]).toStringAsFixed(currencyMeta[selectedCodes[index]]!.precision)}',
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

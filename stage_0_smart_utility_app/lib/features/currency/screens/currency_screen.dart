import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/currency_provider.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Currency Converter'), centerTitle: true),
        body: const SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _AmountInputSection(),
              SizedBox(height: 24),
              _CurrencySelectionRow(),
              SizedBox(height: 32),
              _CurrencyResultDisplay(),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmountInputSection extends StatelessWidget {
  const _AmountInputSection();

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      decoration: const InputDecoration(
        labelText: 'Amount',
        prefixIcon: Icon(Icons.payments_rounded),
        border: OutlineInputBorder(),
      ),
      onChanged: context.read<CurrencyProvider>().updateAmount,
    );
  }
}

class _CurrencySelectionRow extends StatelessWidget {
  const _CurrencySelectionRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _CurrencyDropdown(isFrom: true)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: IconButton(
            icon: const Icon(Icons.swap_horizontal_circle_outlined, size: 32),
            onPressed: () => context.read<CurrencyProvider>().swapCurrencies(),
          ),
        ),
        const Expanded(child: _CurrencyDropdown(isFrom: false)),
      ],
    );
  }
}

class _CurrencyDropdown extends StatelessWidget {
  final bool isFrom;
  const _CurrencyDropdown({required this.isFrom});

  @override
  Widget build(BuildContext context) {
    return Selector<CurrencyProvider, String>(
      selector: (_, p) => isFrom ? p.fromCurrency : p.toCurrency,
      builder: (context, selectedCode, _) {
        final provider = context.read<CurrencyProvider>();
        return DropdownButtonFormField<String>(
          initialValue: selectedCode,
          decoration: InputDecoration(
            labelText: isFrom ? 'From' : 'To',
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          items: provider.availableCurrencies.map((code) => 
            DropdownMenuItem(value: code, child: Text(code))).toList(),
          onChanged: (val) {
            if (val == null) return;
            isFrom ? provider.setFromCurrency(val) : provider.setToCurrency(val);
          },
        );
      },
    );
  }
}

class _CurrencyResultDisplay extends StatelessWidget {
  const _CurrencyResultDisplay();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Selector<CurrencyProvider, double>(
      selector: (_, p) => p.convertedValue,
      builder: (context, result, _) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: colorScheme.secondaryContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorScheme.secondary.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            const Text(
              'CONVERTED AMOUNT',
              style: TextStyle(letterSpacing: 2.0, fontSize: 10, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            FittedBox(
              child: Text(
                result.toStringAsFixed(2), // Financials usually use 2 decimal places
                style: TextStyle(
                  fontSize: 42, 
                  fontWeight: FontWeight.w900, 
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 4),
            // Sub-text to show the target currency code
            Selector<CurrencyProvider, String>(
              selector: (_, p) => p.toCurrency,
              builder: (context, code, _) => Text(
                code,
                style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.secondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
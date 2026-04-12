import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/currency_provider.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  @override
  void initState() {
    super.initState();

    // Ensures provider reset happens after widget is fully mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CurrencyProvider>().reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Currency Converter'),
          centerTitle: true,
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _AmountInput(),
              SizedBox(height: 24),
              _CurrencyRow(),
              SizedBox(height: 32),
              _ResultCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmountInput extends StatelessWidget {
  const _AmountInput();

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      decoration: const InputDecoration(
        labelText: 'Amount',
        prefixIcon: Icon(Icons.payments),
        border: OutlineInputBorder(),
      ),
      onChanged: context.read<CurrencyProvider>().updateAmount,
    );
  }
}

class _CurrencyRow extends StatelessWidget {
  const _CurrencyRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _CurrencyDropdown(isFrom: true)),
        IconButton(
          icon: const Icon(Icons.swap_horiz),
          onPressed: () {
            context.read<CurrencyProvider>().swapCurrencies();
          },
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
      builder: (context, value, _) {
        final provider = context.read<CurrencyProvider>();

        return DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: isFrom ? 'From' : 'To',
            border: const OutlineInputBorder(),
          ),
          items: provider.availableCurrencies
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) {
            if (val == null) return;

            if (isFrom) {
              provider.setFromCurrency(val);
            } else {
              provider.setToCurrency(val);
            }
          },
        );
      },
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Selector<CurrencyProvider, String>(
      selector: (_, p) => p.formattedValue,
      builder: (context, value, _) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: colors.secondaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              const Text(
                'Converted',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              FittedBox(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: colors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/unit_provider.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  @override
  void initState() {
    super.initState();

    // safe reset after widget tree is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<UnitProvider>().reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Unit Converter'),
          centerTitle: true,
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _CategorySelector(),
              SizedBox(height: 24),
              _InputField(),
              SizedBox(height: 24),
              _UnitRow(),
              SizedBox(height: 32),
              _ResultCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategorySelector extends StatelessWidget {
  const _CategorySelector();

  @override
  Widget build(BuildContext context) {
    return Selector<UnitProvider, String>(
      selector: (_, p) => p.selectedCategory,
      builder: (context, category, _) {
        final provider = context.read<UnitProvider>();

        return DropdownButtonFormField<String>(
          initialValue: category,
          decoration: const InputDecoration(
            labelText: 'Category',
            border: OutlineInputBorder(),
          ),
          items: provider.categories
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) {
            if (val != null) provider.setCategory(val);
          },
        );
      },
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField();

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      decoration: const InputDecoration(
        labelText: 'Value',
        prefixIcon: Icon(Icons.edit),
        border: OutlineInputBorder(),
      ),
      onChanged: context.read<UnitProvider>().updateInput,
    );
  }
}

class _UnitRow extends StatelessWidget {
  const _UnitRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _UnitDropdown(isFrom: true)),
        IconButton(
          icon: const Icon(Icons.swap_horiz),
          onPressed: () {
            context.read<UnitProvider>().swapUnits();
          },
        ),
        const Expanded(child: _UnitDropdown(isFrom: false)),
      ],
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  final bool isFrom;
  const _UnitDropdown({required this.isFrom});

  @override
  Widget build(BuildContext context) {
    return Selector<UnitProvider, String>(
      selector: (_, p) => isFrom ? p.fromUnit : p.toUnit,
      builder: (context, value, _) {
        final provider = context.read<UnitProvider>();

        return DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: isFrom ? 'From' : 'To',
            border: const OutlineInputBorder(),
          ),
          items: provider.availableUnits
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) {
            if (val == null) return;

            if (isFrom) {
              provider.setFromUnit(val);
            } else {
              provider.setToUnit(val);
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

    return Selector<UnitProvider, String>(
      selector: (_, p) => p.formattedResult,
      builder: (context, value, _) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: colors.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                'Result',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 8),
              FittedBox(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: colors.onPrimaryContainer,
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
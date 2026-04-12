import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/unit_provider.dart';

class UnitConverterScreen extends StatelessWidget {
  const UnitConverterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Unit Converter'), centerTitle: true),
        body: const SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _CategorySelector(),
              SizedBox(height: 24),
              _InputSection(),
              SizedBox(height: 24),
              _UnitConversionRow(),
              SizedBox(height: 32),
              _ResultDisplay(),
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
    // Selector only triggers a rebuild if the category string actually changes.
    return Selector<UnitProvider, String>(
      selector: (_, p) => p.selectedCategory,
      builder: (context, category, _) => DropdownButtonFormField<String>(
        initialValue: category,
        decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
        items: context.read<UnitProvider>().categories
            .map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
        onChanged: (val) => val != null ? context.read<UnitProvider>().setCategory(val) : null,
      ),
    );
  }
}

class _InputSection extends StatelessWidget {
  const _InputSection();

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      decoration: const InputDecoration(
        labelText: 'Enter Value',
        prefixIcon: Icon(Icons.edit_note_rounded),
      ),
      onChanged: context.read<UnitProvider>().updateInput,
    );
  }
}

class _UnitConversionRow extends StatelessWidget {
  const _UnitConversionRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _UnitDropdown(isFrom: true)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: IconButton(
            icon: const Icon(Icons.swap_horiz_rounded),
            onPressed: () {
              context.read<UnitProvider>().swapUnits();
            },
          ),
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
      builder: (context, selectedUnit, _) {
        final provider = context.read<UnitProvider>();
        return DropdownButton<String>(
          isExpanded: true,
          underline: const SizedBox(),
          value: selectedUnit,
          items: provider.availableUnits.map((unit) => 
            DropdownMenuItem(value: unit, child: Text(unit))).toList(),
          onChanged: (val) {
            if (val == null) return;
            isFrom ? provider.setFromUnit(val) : provider.setToUnit(val);
          },
        );
      },
    );
  }
}

class _ResultDisplay extends StatelessWidget {
  const _ResultDisplay();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Selector<UnitProvider, double>(
      selector: (_, p) => p.convertedValue,
      builder: (context, result, _) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text('RESULT', style: TextStyle(letterSpacing: 1.5, fontSize: 11, color: colorScheme.primary)),
            const SizedBox(height: 8),
            FittedBox( // Ensures large numbers don't overflow the container
              child: Text(
                result.toStringAsFixed(4),
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: colorScheme.onPrimaryContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../models/converter_data.dart';
import '../utils/conversion_utils.dart';

/// A reusable screen for length, weight, and temperature conversions.
class ConverterPage extends StatefulWidget {
  const ConverterPage({
    super.key,
    required this.title,
    required this.type,
    required this.units,
  }) : assert(units.length >= 2, 'At least two units are required.');

  final String title;
  final ConverterType type;
  final List<ConverterUnit> units;

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  late ConverterUnit _fromUnit;
  late ConverterUnit _toUnit;
  final TextEditingController _inputController = TextEditingController();
  String _inputText = '';

  @override
  void initState() {
    super.initState();
    _fromUnit = widget.units.first;
    _toUnit = widget.units[1];
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  double? get _inputValue => double.tryParse(_inputText.trim());

  String? get _validationMessage {
    if (_inputText.trim().isEmpty) {
      return 'Enter a value to see the result.';
    }

    final inputValue = _inputValue;
    if (inputValue == null || !inputValue.isFinite) {
      return 'Please enter a valid number.';
    }

    if (inputValue < 0 && widget.type != ConverterType.temperature) {
      return '${widget.type == ConverterType.length ? 'Length' : 'Weight'} '
          'values cannot be negative.';
    }

    return null;
  }

  double? get _convertedValue {
    final inputValue = _inputValue;
    if (inputValue == null || _validationMessage != null) {
      return null;
    }

    switch (widget.type) {
      case ConverterType.length:
        return convertLength(inputValue, _fromUnit.symbol, _toUnit.symbol);
      case ConverterType.weight:
        return convertWeight(inputValue, _fromUnit.symbol, _toUnit.symbol);
      case ConverterType.temperature:
        return convertTemperature(inputValue, _fromUnit.symbol, _toUnit.symbol);
    }
  }

  String get _resultMessage {
    final validationMessage = _validationMessage;
    if (validationMessage != null) {
      return validationMessage;
    }

    final result = _convertedValue;
    if (result == null) {
      return 'This conversion is not available.';
    }

    return '${result.toStringAsFixed(4)} ${_toUnit.symbol}';
  }

  void _swapUnits() {
    setState(() {
      final previousFromUnit = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = previousFromUnit;
    });
  }

  void _clearInput() {
    _inputController.clear();
    setState(() => _inputText = '');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth > 600 ? 48.0 : 16.0;
            final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                24,
                horizontalPadding,
                bottomInset + 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Enter a value and choose the units to convert.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextField(
                        key: const Key('valueInput'),
                        controller: _inputController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Enter value',
                          prefixIcon: const Icon(Icons.edit_outlined),
                          suffixIcon: IconButton(
                            key: const Key('clearInputButton'),
                            tooltip: 'Clear input',
                            onPressed: _inputText.isEmpty ? null : _clearInput,
                            icon: const Icon(Icons.clear_rounded),
                          ),
                          filled: true,
                          fillColor: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.45),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (value) =>
                            setState(() => _inputText = value),
                      ),
                      const SizedBox(height: 20),
                      _UnitDropdown(
                        dropdownKey: const Key('fromDropdown'),
                        label: 'From',
                        value: _fromUnit,
                        units: widget.units,
                        onChanged: (unit) => setState(() => _fromUnit = unit),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: IconButton.filledTonal(
                          key: const Key('swapUnitsButton'),
                          tooltip: 'Swap units',
                          onPressed: _swapUnits,
                          icon: const Icon(Icons.swap_vert_rounded),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _UnitDropdown(
                        dropdownKey: const Key('toDropdown'),
                        label: 'To',
                        value: _toUnit,
                        units: widget.units,
                        onChanged: (unit) => setState(() => _toUnit = unit),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        key: const Key('resultSection'),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  _validationMessage == null
                                      ? Icons.calculate_outlined
                                      : Icons.info_outline_rounded,
                                  color: theme.colorScheme.onPrimaryContainer,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Result',
                                  style: theme.textTheme.labelLarge,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              _resultMessage,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (_validationMessage == null) ...[
                              const SizedBox(height: 8),
                              Text(
                                '${_inputText.trim()} ${_fromUnit.symbol} to '
                                '${_toUnit.symbol}',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  const _UnitDropdown({
    required this.dropdownKey,
    required this.label,
    required this.value,
    required this.units,
    required this.onChanged,
  });

  final Key dropdownKey;
  final String label;
  final ConverterUnit value;
  final List<ConverterUnit> units;
  final ValueChanged<ConverterUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<ConverterUnit>(
      key: dropdownKey,
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest
            .withValues(alpha: 0.45),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      items: units
          .map(
            (unit) => DropdownMenuItem(
              value: unit,
              child: Text('${unit.label} (${unit.symbol})'),
            ),
          )
          .toList(),
      onChanged: (unit) {
        if (unit != null) {
          onChanged(unit);
        }
      },
    );
  }
}

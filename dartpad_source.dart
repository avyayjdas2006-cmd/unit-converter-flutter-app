import 'package:flutter/material.dart';

void main() => runApp(const UnitConverterApp());

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

enum ConverterType { length, weight, temperature }

class ConverterUnit {
  const ConverterUnit(this.label, this.symbol);

  final String label;
  final String symbol;
}

abstract final class ConverterUnits {
  static const length = [
    ConverterUnit('Metre', 'm'),
    ConverterUnit('Kilometre', 'km'),
    ConverterUnit('Mile', 'mile'),
    ConverterUnit('Centimetre', 'cm'),
  ];

  static const weight = [
    ConverterUnit('Kilogram', 'kg'),
    ConverterUnit('Gram', 'g'),
    ConverterUnit('Pound', 'lb'),
  ];

  static const temperature = [
    ConverterUnit('Celsius', '°C'),
    ConverterUnit('Fahrenheit', '°F'),
  ];
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const categories = [
    _Category(
      'Length Converter',
      Icons.straighten_rounded,
      Colors.blue,
      ConverterType.length,
      ConverterUnits.length,
    ),
    _Category(
      'Weight Converter',
      Icons.scale_rounded,
      Colors.deepOrange,
      ConverterType.weight,
      ConverterUnits.weight,
    ),
    _Category(
      'Temperature Converter',
      Icons.thermostat_rounded,
      Colors.purple,
      ConverterType.temperature,
      ConverterUnits.temperature,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Convert Anything Easily',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          const Text('Choose a category to quickly convert common units.'),
          const SizedBox(height: 24),
          for (final category in categories)
            Card(
              child: ListTile(
                leading: Icon(category.icon, color: category.color),
                title: Text(category.title),
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConverterPage(
                      title: category.title,
                      type: category.type,
                      units: category.units,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Category {
  const _Category(this.title, this.icon, this.color, this.type, this.units);

  final String title;
  final IconData icon;
  final Color color;
  final ConverterType type;
  final List<ConverterUnit> units;
}

class ConverterPage extends StatefulWidget {
  const ConverterPage({
    super.key,
    required this.title,
    required this.type,
    required this.units,
  });

  final String title;
  final ConverterType type;
  final List<ConverterUnit> units;

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final _controller = TextEditingController();
  late ConverterUnit _from;
  late ConverterUnit _to;
  String _input = '';

  @override
  void initState() {
    super.initState();
    _from = widget.units.first;
    _to = widget.units[1];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double? get _value => double.tryParse(_input.trim());

  String? get _validation {
    if (_input.trim().isEmpty) return 'Enter a value to see the result.';
    if (_value == null || !_value!.isFinite) {
      return 'Please enter a valid number.';
    }
    if (_value! < 0 && widget.type != ConverterType.temperature) {
      return widget.type == ConverterType.length
          ? 'Length values cannot be negative.'
          : 'Weight values cannot be negative.';
    }
    return null;
  }

  double? get _result {
    if (_validation != null || _value == null) return null;
    switch (widget.type) {
      case ConverterType.length:
        return convertLength(_value!, _from.symbol, _to.symbol);
      case ConverterType.weight:
        return convertWeight(_value!, _from.symbol, _to.symbol);
      case ConverterType.temperature:
        return convertTemperature(_value!, _from.symbol, _to.symbol);
    }
  }

  @override
  Widget build(BuildContext context) {
    final message = _validation ?? '${_result!.toStringAsFixed(4)} ${_to.symbol}';

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: InputDecoration(
                labelText: 'Enter value',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    setState(() => _input = '');
                  },
                ),
              ),
              onChanged: (value) => setState(() => _input = value),
            ),
            const SizedBox(height: 16),
            _UnitSelector(
              label: 'From',
              value: _from,
              units: widget.units,
              onChanged: (value) => setState(() => _from = value),
            ),
            Center(
              child: IconButton.filledTonal(
                icon: const Icon(Icons.swap_vert),
                onPressed: () => setState(() {
                  final previousFrom = _from;
                  _from = _to;
                  _to = previousFrom;
                }),
              ),
            ),
            _UnitSelector(
              label: 'To',
              value: _to,
              units: widget.units,
              onChanged: (value) => setState(() => _to = value),
            ),
            const SizedBox(height: 24),
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Result'),
                    const SizedBox(height: 8),
                    Text(
                      message,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    if (_validation == null) ...[
                      const SizedBox(height: 8),
                      Text('$_input ${_from.symbol} to ${_to.symbol}'),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnitSelector extends StatelessWidget {
  const _UnitSelector({
    required this.label,
    required this.value,
    required this.units,
    required this.onChanged,
  });

  final String label;
  final ConverterUnit value;
  final List<ConverterUnit> units;
  final ValueChanged<ConverterUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<ConverterUnit>(
      initialValue: value,
      isExpanded: true,
      decoration: const InputDecoration(border: OutlineInputBorder()),
      hint: Text(label),
      items: [
        for (final unit in units)
          DropdownMenuItem(
            value: unit,
            child: Text('${unit.label} (${unit.symbol})'),
          ),
      ],
      onChanged: (unit) {
        if (unit != null) onChanged(unit);
      },
    );
  }
}

double? convertLength(double value, String from, String to) {
  const units = {'m': 1.0, 'km': 1000.0, 'mile': 1609.344, 'cm': 0.01};
  return _convertUsingBase(value, from, to, units);
}

double? convertWeight(double value, String from, String to) {
  const units = {'kg': 1.0, 'g': 0.001, 'lb': 0.45359237};
  return _convertUsingBase(value, from, to, units);
}

double? _convertUsingBase(
  double value,
  String from,
  String to,
  Map<String, double> units,
) {
  final fromFactor = units[from];
  final toFactor = units[to];
  if (fromFactor == null || toFactor == null) return null;
  return value * fromFactor / toFactor;
}

double? convertTemperature(double value, String from, String to) {
  if (from == to && (from == '°C' || from == '°F')) return value;
  if (from == '°C' && to == '°F') return value * 9 / 5 + 32;
  if (from == '°F' && to == '°C') return (value - 32) * 5 / 9;
  return null;
}

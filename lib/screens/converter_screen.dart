import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../widgets/custom_textfield.dart';

class ConverterScreen extends StatefulWidget {
  final String categoryName;
  const ConverterScreen({super.key, required this.categoryName});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController _inputController = TextEditingController();
  
  String _fromUnit = '';
  String _toUnit = '';
  double _result = 0.0;
  
  List<String> _units = [];
  
  final Map<String, List<String>> _categoryUnits = {
    'Length': ['Meters', 'Kilometers', 'Centimeters', 'Millimeters', 'Inches', 'Feet', 'Miles'],
    'Weight': ['Kilograms', 'Grams', 'Milligrams', 'Pounds', 'Ounces'],
    'Temperature': ['Celsius', 'Fahrenheit', 'Kelvin'],
    'Area': ['Square Meters', 'Square Kilometers', 'Square Feet', 'Acres', 'Hectares'],
    'Data Usage': ['Megabytes (MB)', 'Gigabytes (GB)', 'Terabytes (TB)'],
    'Speed': ['Km/h', 'M/s', 'Miles/h (mph)'],
    'Time': ['Seconds', 'Minutes', 'Hours', 'Days'],
    'Data Storage': ['Bytes', 'Kilobytes', 'Megabytes', 'Gigabytes', 'Terabytes'],
  };

  @override
  void initState() {
    super.initState();
    _units = _categoryUnits[widget.categoryName] ?? ['Unit 1', 'Unit 2'];
    if (_units.length >= 2) {
      _fromUnit = _units[0];
      _toUnit = _units[1];
    }
  }

  void _convert() {
    if (_inputController.text.isEmpty) {
      setState(() {
        _result = 0.0;
      });
      return;
    }

    double inputValue = double.tryParse(_inputController.text) ?? 0.0;
    double outputValue = 0.0;

    if (widget.categoryName == 'Length') {
      double valueInMeters = _toBaseLength(inputValue, _fromUnit);
      outputValue = _fromBaseLength(valueInMeters, _toUnit);
    } else if (widget.categoryName == 'Weight') {
      double valueInKg = _toBaseWeight(inputValue, _fromUnit);
      outputValue = _fromBaseWeight(valueInKg, _toUnit);
    } else if (widget.categoryName == 'Temperature') {
      outputValue = _convertTemperature(inputValue, _fromUnit, _toUnit);
    } else {
      outputValue = inputValue; 
    }

    setState(() {
      _result = outputValue;
    });

    _saveToHistory(inputValue, outputValue);
  }

  double _toBaseLength(double val, String unit) {
    switch (unit) {
      case 'Kilometers': return val * 1000;
      case 'Centimeters': return val / 100;
      case 'Millimeters': return val / 1000;
      case 'Inches': return val * 0.0254;
      case 'Feet': return val * 0.3048;
      case 'Miles': return val * 1609.34;
      default: return val;
    }
  }

  double _fromBaseLength(double meters, String unit) {
    switch (unit) {
      case 'Kilometers': return meters / 1000;
      case 'Centimeters': return meters * 100;
      case 'Millimeters': return meters * 1000;
      case 'Inches': return meters / 0.0254;
      case 'Feet': return meters / 0.3048;
      case 'Miles': return meters / 1609.34;
      default: return meters;
    }
  }

  double _toBaseWeight(double val, String unit) {
    switch (unit) {
      case 'Grams': return val / 1000;
      case 'Milligrams': return val / 1000000;
      case 'Pounds': return val * 0.453592;
      case 'Ounces': return val * 0.0283495;
      default: return val;
    }
  }

  double _fromBaseWeight(double kg, String unit) {
    switch (unit) {
      case 'Grams': return kg * 1000;
      case 'Milligrams': return kg * 1000000;
      case 'Pounds': return kg / 0.453592;
      case 'Ounces': return kg / 0.0283495;
      default: return kg;
    }
  }

  double _convertTemperature(double val, String from, String to) {
    if (from == to) return val;
    double celsius = val;
    
    if (from == 'Fahrenheit') {
      celsius = (val - 32) * 5 / 9;
    } else if (from == 'Kelvin') {
      celsius = val - 273.15;
    }

    if (to == 'Fahrenheit') {
      return (celsius * 9 / 5) + 32;
    } else if (to == 'Kelvin') {
      return celsius + 273.15;
    }
    return celsius;
  }

  void _swapUnits() {
    setState(() {
      String temp = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = temp;
      _convert();
    });
  }

  void _saveToHistory(double input, double output) {
    var box = Hive.box('historyBox');
    String record = '${input.toStringAsFixed(2)} $_fromUnit = ${output.toStringAsFixed(2)} $_toUnit (${widget.categoryName})';
    box.add({
      'record': record,
      'time': DateTime.now().toString(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          ValueListenableBuilder(
            valueListenable: Hive.box('favoritesBox').listenable(),
            builder: (context, Box box, _) {
              bool isFav = box.values.contains(widget.categoryName);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.star : Icons.star_border,
                  color: isFav ? Colors.amber : null,
                ),
                onPressed: () {
                  if (isFav) {
                    var key = box.keys.firstWhere(
                      (k) => box.get(k) == widget.categoryName,
                      orElse: () => null,
                    );
                    if (key != null) box.delete(key);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${widget.categoryName} removed from Favorites!')),
                    );
                  } else {
                    box.add(widget.categoryName);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${widget.categoryName} added to Favorites!')),
                    );
                  }
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('From', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    DropdownButton<String>(
                      value: _fromUnit,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: _units.map((String unit) {
                        return DropdownMenuItem<String>(
                          value: unit,
                          child: Text(unit, style: const TextStyle(fontWeight: FontWeight.w600)),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _fromUnit = newValue!;
                          _convert();
                        });
                      },
                    ),
                    const Divider(height: 20),
                    CustomTextField(
                      controller: _inputController,
                      onChanged: (val) => _convert(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            IconButton.filled(
              onPressed: _swapUnits,
              icon: const Icon(Icons.swap_vert),
              iconSize: 28,
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('To', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    DropdownButton<String>(
                      value: _toUnit,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: _units.map((String unit) {
                        return DropdownMenuItem<String>(
                          value: unit,
                          child: Text(unit, style: const TextStyle(fontWeight: FontWeight.w600)),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _toUnit = newValue!;
                          _convert();
                        });
                      },
                    ),
                    const Divider(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _result == 0.0 ? '0' : _result.toStringAsFixed(4),
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }
}
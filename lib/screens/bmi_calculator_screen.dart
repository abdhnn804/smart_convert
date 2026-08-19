import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import 'dart:math';

class BMICalculatorScreen extends StatefulWidget {
  const BMICalculatorScreen({super.key});

  @override
  State<BMICalculatorScreen> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  
  double _bmi = 0.0;
  String _status = '';
  Color _statusColor = Colors.grey;

  void _calculateBMI() {
    if (_weightController.text.isEmpty || _heightController.text.isEmpty) {
      setState(() {
        _bmi = 0.0;
        _status = '';
      });
      return;
    }

    double weight = double.tryParse(_weightController.text) ?? 0.0;
    double heightInCm = double.tryParse(_heightController.text) ?? 0.0;

    if (weight > 0 && heightInCm > 0) {
      double heightInMeter = heightInCm / 100;
      double bmiValue = weight / pow(heightInMeter, 2);

      String statusText;
      Color color;

      if (bmiValue < 18.5) {
        statusText = 'Underweight';
        color = Colors.blue;
      } else if (bmiValue >= 18.5 && bmiValue <= 24.9) {
        statusText = 'Normal (Healthy)';
        color = Colors.green;
      } else if (bmiValue >= 25 && bmiValue <= 29.9) {
        statusText = 'Overweight';
        color = Colors.orange;
      } else {
        statusText = 'Obese';
        color = Colors.red;
      }

      setState(() {
        _bmi = bmiValue;
        _status = statusText;
        _statusColor = color;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Weight (Kilograms)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _weightController,
              onChanged: (val) => _calculateBMI(),
            ),
            const SizedBox(height: 24),
            const Text('Height (Centimeters)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _heightController,
              onChanged: (val) => _calculateBMI(),
            ),
            const SizedBox(height: 48),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'Your BMI',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _bmi == 0.0 ? '0.0' : _bmi.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_status.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: _statusColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _status,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _statusColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              '* Note: BMI is an estimate of body fat and a good gauge of your risk for diseases that can occur with more body fat.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }
}
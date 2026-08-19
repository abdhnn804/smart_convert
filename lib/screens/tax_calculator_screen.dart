import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';

class TaxCalculatorScreen extends StatefulWidget {
  const TaxCalculatorScreen({super.key});

  @override
  State<TaxCalculatorScreen> createState() => _TaxCalculatorScreenState();
}

class _TaxCalculatorScreenState extends State<TaxCalculatorScreen> {
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _taxController = TextEditingController();
  
  double _finalPrice = 0.0;
  double _taxAmount = 0.0;
  bool _isTaxIncluded = false;

  void _calculateTax() {
    if (_priceController.text.isEmpty) {
      setState(() {
        _finalPrice = 0.0;
        _taxAmount = 0.0;
      });
      return;
    }

    double originalPrice = double.tryParse(_priceController.text) ?? 0.0;
    double taxPercentage = double.tryParse(_taxController.text) ?? 0.0;

    if (originalPrice > 0) {
      double taxValue;
      double finalValue;

      if (_isTaxIncluded) {
        finalValue = originalPrice / (1 + (taxPercentage / 100));
        taxValue = originalPrice - finalValue;
      } else {
        taxValue = (originalPrice * taxPercentage) / 100;
        finalValue = originalPrice + taxValue;
      }

      setState(() {
        _taxAmount = taxValue;
        _finalPrice = finalValue;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tax Calculator', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Amount', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _priceController,
              onChanged: (val) => _calculateTax(),
            ),
            const SizedBox(height: 24),
            const Text('Tax Rate (%)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _taxController,
              onChanged: (val) => _calculateTax(),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Price includes Tax?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  Switch(
                    value: _isTaxIncluded,
                    onChanged: (value) {
                      setState(() {
                        _isTaxIncluded = value;
                        _calculateTax();
                      });
                    },
                  ),
                ],
              ),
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
                  Text(
                    _isTaxIncluded ? 'Price before Tax' : 'Total Price (incl. Tax)',
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _finalPrice == 0.0 ? '0' : _finalPrice.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.receipt_long, color: Colors.red, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Tax Amount: ${_taxAmount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    _taxController.dispose();
    super.dispose();
  }
}
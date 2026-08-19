import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';

class DiscountCalculatorScreen extends StatefulWidget {
  const DiscountCalculatorScreen({super.key});

  @override
  State<DiscountCalculatorScreen> createState() => _DiscountCalculatorScreenState();
}

class _DiscountCalculatorScreenState extends State<DiscountCalculatorScreen> {
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  
  double _finalPrice = 0.0;
  double _savings = 0.0;

  void _calculateDiscount() {
    if (_priceController.text.isEmpty) {
      setState(() {
        _finalPrice = 0.0;
        _savings = 0.0;
      });
      return;
    }

    double originalPrice = double.tryParse(_priceController.text) ?? 0.0;
    double discountPercentage = double.tryParse(_discountController.text) ?? 0.0;

    if (discountPercentage > 100) {
      discountPercentage = 100;
      _discountController.text = '100';
    }

    if (originalPrice > 0) {
      double savedAmount = (originalPrice * discountPercentage) / 100;
      double finalAmount = originalPrice - savedAmount;

      setState(() {
        _savings = savedAmount;
        _finalPrice = finalAmount;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discount Calculator', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Original Price', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _priceController,
              onChanged: (val) => _calculateDiscount(),
            ),
            const SizedBox(height: 24),
            const Text('Discount (%)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            CustomTextField(
              controller: _discountController,
              onChanged: (val) => _calculateDiscount(),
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
                    'Final Price',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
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
                      color: Colors.green.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.savings, color: Colors.green, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'You Save: ${_savings.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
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
    _discountController.dispose();
    super.dispose();
  }
}
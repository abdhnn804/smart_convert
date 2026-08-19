import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../widgets/category_card.dart';
import 'converter_screen.dart';
import 'bmi_calculator_screen.dart';
import 'age_calculator_screen.dart';
import 'discount_calculator_screen.dart';
import 'tax_calculator_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CategoryModel> allCategories = [
    CategoryModel(id: 'length', title: 'Length', icon: Icons.straighten),
    CategoryModel(id: 'weight', title: 'Weight', icon: Icons.fitness_center),
    CategoryModel(id: 'temperature', title: 'Temperature', icon: Icons.thermostat),
    CategoryModel(id: 'area', title: 'Area', icon: Icons.square_foot),
    CategoryModel(id: 'volume', title: 'Data Usage', icon: Icons.view_in_ar),
    CategoryModel(id: 'speed', title: 'Speed', icon: Icons.speed),
    CategoryModel(id: 'time', title: 'Time', icon: Icons.access_time),
    CategoryModel(id: 'data', title: 'Data Storage', icon: Icons.storage),
    CategoryModel(id: 'bmi', title: 'BMI Calculator', icon: Icons.accessibility_new),
    CategoryModel(id: 'age', title: 'Age Calculator', icon: Icons.calendar_month),
    CategoryModel(id: 'discount', title: 'Discount', icon: Icons.local_offer),
    CategoryModel(id: 'tax', title: 'Tax Calculator', icon: Icons.receipt_long),
  ];

  List<CategoryModel> filteredCategories = [];

  @override
  void initState() {
    super.initState();
    filteredCategories = allCategories;
  }

  void _filterCategories(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredCategories = allCategories;
      } else {
        filteredCategories = allCategories
            .where((cat) => cat.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartConvert', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              onChanged: _filterCategories,
              decoration: InputDecoration(
                hintText: 'Search converters...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredCategories.isEmpty
                  ? const Center(
                      child: Text('No converter found!', style: TextStyle(fontSize: 16, color: Colors.grey)),
                    )
                  : GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: filteredCategories.length,
                      itemBuilder: (context, index) {
                        return CategoryCard(
                          category: filteredCategories[index],
                          onTap: () {
                            if (filteredCategories[index].id == 'bmi') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const BMICalculatorScreen()));
                            } else if (filteredCategories[index].id == 'age') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const AgeCalculatorScreen()));
                            } else if (filteredCategories[index].id == 'discount') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const DiscountCalculatorScreen()));
                            } else if (filteredCategories[index].id == 'tax') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TaxCalculatorScreen()));
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ConverterScreen(categoryName: filteredCategories[index].title),
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
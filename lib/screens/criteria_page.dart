import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/dish.dart';
import '../services/dish_api.dart';
import '../widgets/app_bottom_bar.dart';
import 'generated_meal_plan_page.dart';

// Lets the user choose the criteria for their meal plan.
class CriteriaPage extends StatefulWidget {
  const CriteriaPage({super.key, required this.onMealPlanGenerated});

  // Sends the generated meals back to HomePage so they can be saved.
  final ValueChanged<List<Dish>> onMealPlanGenerated;

  @override
  State<CriteriaPage> createState() => _CriteriaPageState();
}

class _CriteriaPageState extends State<CriteriaPage> {
  // Stores which dietary options the user has selected.
  bool _vegetarian = false;
  bool _vegan = false;
  bool _glutenFree = false;
  bool _lactoseFree = false;

  // Keeps track of whether a meal plan is currently being generated.
  bool _isGenerating = false;

  // Stores the selected number of people and meals.
  int _peopleCount = 1;
  int _mealCount = 1;

  // Sends the selected criteria to the API and opens the generated meal plan.
  Future<void> _generateMealPlan() async {
    setState(() => _isGenerating = true);

    try {
      final meals = await fetchRandomDishes(
        vegan: _vegan,
        peopleCount: _peopleCount,
        mealCount: _mealCount,
      );
      if (!mounted) return;

      // Save the generated meals on HomePage so they can be opened again.
      widget.onMealPlanGenerated(meals);

      await Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) => GeneratedMealPlanPage(meals: meals),
        ),
      );
    } on ApiException catch (error) {
      _showError(error.message);
    } on http.ClientException catch (error) {
      _showError('Kunne ikke få forbindelse til serveren: ${error.message}');
    } on TimeoutException {
      _showError('Serveren svarede ikke i tide. Prøv igen.');
    } on FormatException catch (error) {
      _showError('Serveren sendte data, vi ikke kunne læse: ${error.message}');
    } finally {
      // Remove the loading indicator when the request is finished.
      if (mounted) {
        setState(() => _isGenerating = false);
      }
    }
  }

  // Shows an error message at the bottom of the screen.
  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Retur'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black,
                  ),
                ),
              ),
              const Text(
                'Valg af kriterier',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Udfyld venligst felterne nedenfor for at få din madplan',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: DropdownMenu<int>(
                      width: double.infinity,
                      label: const Text('Vælg antal personer'),
                      initialSelection: _peopleCount,
                      onSelected: (value) {
                        if (value != null) {
                          setState(() => _peopleCount = value);
                        }
                      },
                      dropdownMenuEntries: const [
                        DropdownMenuEntry(value: 1, label: '1'),
                        DropdownMenuEntry(value: 2, label: '2'),
                        DropdownMenuEntry(value: 3, label: '3'),
                        DropdownMenuEntry(value: 4, label: '4'),
                        DropdownMenuEntry(value: 5, label: '5'),
                        DropdownMenuEntry(value: 6, label: '6'),
                        DropdownMenuEntry(value: 7, label: '7'),
                        DropdownMenuEntry(value: 8, label: '8'),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownMenu<int>(
                      width: double.infinity,
                      label: const Text('Vælg antal måltider'),
                      initialSelection: _mealCount,
                      onSelected: (value) {
                        if (value != null) {
                          setState(() => _mealCount = value);
                        }
                      },
                      dropdownMenuEntries: const [
                        DropdownMenuEntry(value: 1, label: '1'),
                        DropdownMenuEntry(value: 2, label: '2'),
                        DropdownMenuEntry(value: 3, label: '3'),
                        DropdownMenuEntry(value: 4, label: '4'),
                        DropdownMenuEntry(value: 5, label: '5'),
                        DropdownMenuEntry(value: 6, label: '6'),
                        DropdownMenuEntry(value: 7, label: '7'),
                        DropdownMenuEntry(value: 8, label: '8'),
                      ],
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  children: [
                    CheckboxListTile(
                      title: const Text('Vegetarisk'),
                      value: _vegetarian,
                      onChanged: (value) {
                        setState(() => _vegetarian = value ?? false);
                      },
                    ),
                    CheckboxListTile(
                      title: const Text('Vegansk'),
                      value: _vegan,
                      onChanged: (value) {
                        // This option is currently passed to the API.
                        setState(() => _vegan = value ?? false);
                      },
                    ),
                    CheckboxListTile(
                      title: const Text('Glutenfri'),
                      value: _glutenFree,
                      onChanged: (value) {
                        setState(() => _glutenFree = value ?? false);
                      },
                    ),
                    CheckboxListTile(
                      title: const Text('Laktosefri'),
                      value: _lactoseFree,
                      onChanged: (value) {
                        setState(() => _lactoseFree = value ?? false);
                      },
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: _isGenerating ? null : _generateMealPlan,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                  foregroundColor: Colors.black,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.black, width: 2),
                ),
                child: _isGenerating
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Generer madplan'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomBar(),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../widgets/app_bottom_bar.dart';

// Builds a shopping list from all ingredients in the generated meals.
class ShoppingListPage extends StatefulWidget {
  const ShoppingListPage({super.key, required this.meals});

  final List<Dish> meals;

  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  // Stores which ingredients the user has checked off.
  final Set<String> _checkedIngredients = {};

  // Collects all ingredients from the meals and removes empty entries.
  List<String> get _ingredients {
    return widget.meals
        .expand((dish) => dish.ingredients)
        .map((ingredient) => ingredient.trim())
        .where((ingredient) => ingredient.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = _ingredients;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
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
                'ShoppingList',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              if (ingredients.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      'Der er ingen ingredienser tilgængelige for retterne endnu.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: ingredients.length,
                    itemBuilder: (context, index) {
                      final ingredient = ingredients[index];
                      return CheckboxListTile(
                        title: Text(ingredient),
                        value: _checkedIngredients.contains(ingredient),
                        onChanged: (checked) {
                          setState(() {
                            if (checked ?? false) {
                              _checkedIngredients.add(ingredient);
                            } else {
                              _checkedIngredients.remove(ingredient);
                            }
                          });
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomBar(),
    );
  }
}

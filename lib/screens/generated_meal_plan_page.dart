import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../widgets/app_bottom_bar.dart';
import 'recipe_page.dart';
import 'shopping_list_page.dart';

// Displays the meals returned by the API in a list.
class GeneratedMealPlanPage extends StatelessWidget {
  const GeneratedMealPlanPage({super.key, required this.meals});

  final List<Dish> meals;

  @override
  Widget build(BuildContext context) {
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
                'Din madplan',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: meals.length,
                  itemBuilder: (context, index) {
                    final dish = meals[index];
                    return ListTile(
                      title: Text(dish.name),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        // Opens the recipe page for the selected meal.
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => RecipePage(dish: dish),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: () {
                    // Opens the shopping list using the meals from this plan.
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => ShoppingListPage(meals: meals),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    textStyle: const TextStyle(fontSize: 18),
                    foregroundColor: Colors.black,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.black, width: 2),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(width: 8),
                      Icon(Icons.shopping_cart_outlined),
                      SizedBox(width: 8),
                      Text('Generer indkøbsliste'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomBar(),
    );
  }
}

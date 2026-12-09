import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../widgets/app_bottom_bar.dart';

// Displays the recipe for the selected meal.
class RecipePage extends StatelessWidget {
  const RecipePage({super.key, required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Retur'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                    ),
                  ),
                  const Icon(Icons.favorite_border, color: Colors.black),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                dish.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text(
                'Ingredienser',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              ...dish.ingredients.map((ingredient) => Text('• $ingredient')),
              const SizedBox(height: 16),
              Text(
                'Fremgangsmåde',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(dish.recipe),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomBar(),
    );
  }
}

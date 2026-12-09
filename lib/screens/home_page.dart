import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../widgets/app_bottom_bar.dart';
import 'criteria_page.dart';
import 'generated_meal_plan_page.dart';

// Main menu where the user can choose what to do.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Stores the latest generated meal plan so it can be opened again.
  List<Dish> _latestMeals = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Velkommen',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // Save the generated meals through this callback.
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => CriteriaPage(
                          onMealPlanGenerated: (meals) {
                            setState(() {
                              _latestMeals = meals;
                            });
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Colors.black, width: 2),
                  ),
                  child: const Text('Generer ny madplan'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  // The button is disabled until a meal plan has been generated.
                  onPressed: _latestMeals.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) =>
                                  GeneratedMealPlanPage(meals: _latestMeals),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Colors.black, width: 2),
                  ),
                  child: const Text('Se denne uges madplan'),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomBar(),
    );
  }
}

# Madplan Flutter App

## About the project

This project is a meal-planning app made with Flutter and Dart. It helps users
plan meals by requesting a random meal plan based on selected criteria.

The app communicates with a backend API to get the meals.

## Features

- Log in using demo accounts.
- Generate a meal plan.
- Choose the number of people.
- Choose how many meals to generate.
- Select dietary preferences. Currently, only the vegan preference is sent to
  the backend.
- View the generated meals.
- View ingredients and recipes for each meal.
- Generate a shopping list based on ingredients returned by the API.
- Check off ingredients on the shopping list.
- Reopen the latest generated meal plan from the home screen while the app is
  running.

The latest plan is kept in memory only and is not saved when the app is closed.
The favorites and shopping-list icons in the bottom navigation bar are visual
placeholders; the shopping list can currently be opened from the meal-plan
screen.

## Demo login

| Username | Password |
|---|---|
| michelle | 1234 |
| simon | 1234 |

These demo credentials are checked locally. This is not a real or secure user
authentication system.

## Technologies used

- Flutter
- Dart
- REST-style API
- JSON
- HTTP package
- Docker (for running the backend and database)

## How to run the project

1. Open the project in IntelliJ.
2. Make sure Flutter and Dart are installed and configured.
3. Make sure Docker is installed and running.
4. Start the backend and database using Docker Compose.
5. Make sure the backend API is running on port `8080`.
6. In the project directory, run `flutter pub get`.
7. Run the Flutter app from IntelliJ or with `flutter run`.

**Note:** The backend and database must be running in Docker before generating
a meal plan.

When running on an Android emulator, the app uses `10.0.2.2` to connect to the
backend instead of `localhost`. Other platforms use `localhost`.

## API request

The app calls `GET /dishes/random` with these query parameters:

| Parameter | Meaning |
|---|---|
| `vegan` | Whether the vegan option is selected (`true` or `false`) |
| `meals` | Number of people/portions |
| `count` | Number of dishes to return |

The API is expected to return a JSON list of dishes containing `Id`, `Name`,
`Ingredients`, `Meals`, `Vegan`, and `Recipe` fields. The request handling is
in `lib/services/dish_api.dart`, and the dish model is in `lib/models/dish.dart`.

## Notes

This is a school project made as part of the 3rd-semester Datamatiker education.
Some features are still under development, and the login currently uses demo
accounts instead of a real user system.

import 'package:flutter/material.dart';

import 'home_page.dart';

// Login screen where the user enters their details to access the app.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Demo accounts used to test the login.
  static const List<Map<String, String>> _demoUsers = [
    {'username': 'michelle', 'password': '1234'},
    {'username': 'simon', 'password': '1234'},
  ];

  // Controllers used to get the text entered in the two fields.
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Remove the controllers when the screen is closed.
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Checks whether the entered username and password matches one of the demo accounts.
  void _login() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;
    final isValidUser = _demoUsers.any(
      (user) => user['username'] == username && user['password'] == password,
    );

    if (!isValidUser) {
      // Show a high-contrast error when the login details are incorrect.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: const Text(
            'Forkert brugernavn eller adgangskode.',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      );
      return;
    }

    // Open HomePage and remove the login page from the navigation stack.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Log ind',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Brugernavn eller e-mail',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Adgangskode',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.black, width: 2),
                    ),
                    child: const Text('Fortsæt'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

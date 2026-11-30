import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String? error;
  String? welcome;

  bool validateForm() {
    final email = emailController.text.trim();
    if (email.isEmpty || passwordController.text.isEmpty) {
      error = 'Email and password are required';
      return false;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      error = 'Enter a valid email address';
      return false;
    }
    return true;
  }

  Future<void> authenticateUser() async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    final savedPassword = prefs.getString('password');
    if (emailController.text.trim() == savedEmail &&
        passwordController.text == savedPassword) {
      error = null;
      welcome = 'Welcome back, ${prefs.getString('username')}!';
    } else {
      welcome = null;
      error = 'Invalid email or password';
    }
    if (mounted) setState(() {});
  }

  void handleLogin() {
    if (validateForm()) {
      authenticateUser();
    } else {
      welcome = null;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habitt - Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              children: [
                const Icon(Icons.check_circle_outline, size: 64, color: Colors.teal),
                const SizedBox(height: 16),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Enter your email', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Enter your password', border: OutlineInputBorder()),
                ),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(error!, style: const TextStyle(color: Colors.red)),
                  ),
                if (welcome != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(welcome!, style: const TextStyle(color: Colors.green)),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: handleLogin, child: const Text('Login')),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  child: const Text("Don't have an account? Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

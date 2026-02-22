import 'package:flutter/material.dart';

import '../utils/firebase_service.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    FirebaseService.auth.authStateChanges().listen((currentUser) {
      if (currentUser != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomePage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 32.0),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                      label: Text('Email')
                  ),
                  validator: (text) {
                    if (text != null && text.isNotEmpty && text.length >= 6) {
                      return null;
                    }
                    return 'Invalid email';
                  },
                ),
                SizedBox(height: 16.0),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                      label: Text('Password')
                  ),
                  validator: (text) {
                    if (text != null && text.isNotEmpty && text.length >= 6) {
                      return null;
                    }
                    return 'Invalid password';
                  },
                ),
                SizedBox(height: 16.0),
                ElevatedButton(
                  onPressed: () {
                    _validateFormAndLogin();
                  },
                  child: Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _validateFormAndLogin() {
    // Validate the form
    final isFormValid = _formKey.currentState?.validate();

    if (isFormValid ?? false) {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      // Call the Firebase method for sign in with validated email and password
      FirebaseService.signInWithEmailAndPassword(email, password);
    }
  }
}

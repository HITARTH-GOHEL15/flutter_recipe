import 'package:flutter/material.dart';
import 'package:flutter_recipe/screens/signup_screen.dart';
import 'package:lottie/lottie.dart';

import '../material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass  = TextEditingController();
  bool _loading = false;
  bool _hidePass = true;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _loading = true);
    try {
      final user = await AuthService().signInWithEmailAndPassword(_email.text, _pass.text);
      if (user != null && mounted) {
        Navigator.pushAndRemoveUntil(context,
            MaterialPageRoute(builder: (_) => const HomeScreen()), (_) => false);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                // Logo
                Lottie.asset("assets/animations/login.json" , width: 200, height: 200),

                const SizedBox(height: 24),

                Text('Welcome Back',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('Your kitchen favorites are waiting 🍃',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),

                const SizedBox(height: 36),

                AppTextField(controller: _email, label: 'Email', icon: Icons.email_outlined),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _pass, label: 'Password',
                  icon: Icons.lock_outline, obscure: _hidePass,
                  suffix: IconButton(
                    icon: Icon(_hidePass ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _hidePass = !_hidePass),
                  ),
                ),

                const SizedBox(height: 24),

                AppButton(label: 'Login', onPressed: _login, loading: _loading),

                const SizedBox(height: 16),

                TextButton(
                  onPressed: () => Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => const SignupScreen())),
                  child: const Text("Don't have an account? Register here",
                      style: TextStyle(color: kGreen)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
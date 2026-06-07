import 'package:flutter/material.dart';

import '../material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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

  Future<void> _signup() async {
    setState(() => _loading = true);
    try {
      final user = await AuthService().registerWithEmailAndPassword(_email.text, _pass.text);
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
                CircleAvatar(radius: 36, backgroundColor: kGreen,
                    child: const Icon(Icons.restaurant_menu, color: Colors.white, size: 36)),

                const SizedBox(height: 24),

                Text('Create Account',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('Join thousands of food lovers 🌿',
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

                AppButton(label: 'Sign Up', onPressed: _signup, loading: _loading),

                const SizedBox(height: 16),

                TextButton(
                  onPressed: () => Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => const LoginScreen())),
                  child: const Text('Already have an account? Login here',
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
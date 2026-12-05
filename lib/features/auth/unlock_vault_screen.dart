import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UnlockVaultScreen extends StatefulWidget {
  const UnlockVaultScreen({super.key});

  @override
  State<UnlockVaultScreen> createState() => _UnlockVaultScreenState();
}

class _UnlockVaultScreenState extends State<UnlockVaultScreen> {
  final _pinController = TextEditingController();
  bool _isLoading = false;

  void _unlock() async {
    setState(() => _isLoading = true);
    // TODO: Connect to KeyManagementService to verify and unlock
    await Future.delayed(const Duration(seconds: 1)); // Mock verification
    setState(() => _isLoading = false);
    
    if (mounted) {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 80, color: Color(0xFF00E5FF)),
              const SizedBox(height: 24),
              const Text(
                'افتح خزنتك',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _pinController,
                obscureText: true,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, letterSpacing: 8),
                decoration: const InputDecoration(
                  hintText: 'PIN / Password',
                ),
              ),
              const SizedBox(height: 32),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _unlock,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Text('فتح'),
                    ),
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: () {
                  // TODO: Trigger biometric auth
                },
                icon: const Icon(Icons.fingerprint),
                label: const Text('استخدام البصمة'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/auth_api.dart';
import 'profile_screen.dart';

class LoginScreen extends StatefulWidget {
  final AuthApi api;
  const LoginScreen({super.key, required this.api});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _pwdCtrl = TextEditingController();
  bool _loading = false;
  String? _message;

  Future<void> _login() async {
    setState(() { _loading = true; _message = null; });
    final res = await widget.api.login(_emailCtrl.text, _pwdCtrl.text);
    setState(() { _loading = false; });
    if (res['status_code'] == 200) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => ProfileScreen(api: widget.api)),
      );
    } else {
      setState(() { _message = res['error']?.toString() ?? 'Login failed'; });
    }
  }

  Future<void> _register() async {
    setState(() { _loading = true; _message = null; });
    final res = await widget.api.register(_emailCtrl.text, _pwdCtrl.text);
    setState(() { _loading = false; _message = res['message']?.toString() ?? res['error']?.toString(); });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: _pwdCtrl, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 16),
            if (_message != null) Text(_message!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _loading ? null : _login,
                  child: _loading ? const CircularProgressIndicator() : const Text('Login'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: _loading ? null : _register,
                  child: const Text('Register'),
                ),
              ),
            ])
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/auth_api.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final AuthApi api;
  const ProfileScreen({super.key, required this.api});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _user;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final res = await widget.api.me();
    setState(() {
      _loading = false;
      if (res['status_code'] == 200) {
        _user = res['user'] as Map<String, dynamic>?;
      } else {
        _error = res['error']?.toString() ?? 'Failed to fetch profile';
      }
    });
  }

  Future<void> _logout() async {
    await widget.api.logout();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => LoginScreen(api: widget.api)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), actions: [
        IconButton(onPressed: _logout, icon: const Icon(Icons.logout))
      ]),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _error != null
                ? Text(_error!, style: const TextStyle(color: Colors.red))
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Email: ${_user?['email'] ?? ''}'),
                      const SizedBox(height: 8),
                      Text('User ID: ${_user?['id'] ?? ''}'),
                      const SizedBox(height: 8),
                      Text('Created: ${_user?['created_at'] ?? ''}'),
                      const SizedBox(height: 24),
                      ElevatedButton(onPressed: _logout, child: const Text('Logout')),
                    ],
                  ),
      ),
    );
  }
}

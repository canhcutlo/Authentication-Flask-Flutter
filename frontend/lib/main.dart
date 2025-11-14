import 'dart:io';
import 'package:flutter/material.dart';
import 'services/auth_api.dart';
import 'screens/login_screen.dart';

void main() {
  // Choose base URL according to platform (Android emulator uses 10.0.2.2)
  final baseUrl = Platform.isAndroid ? 'http://10.0.2.2:5000' : 'http://127.0.0.1:5000';
  runApp(MyApp(baseUrl: baseUrl));
}

class MyApp extends StatelessWidget {
  final String baseUrl;
  const MyApp({super.key, required this.baseUrl});

  @override
  Widget build(BuildContext context) {
    final api = AuthApi(baseUrl: baseUrl);
    return MaterialApp(
      title: 'Auth Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo), useMaterial3: true),
      home: LoginScreen(api: api),
    );
  }
}

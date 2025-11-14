import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApi {
  // Adjust baseUrl depending on platform: Android emulator uses 10.0.2.2
  final String baseUrl;
  final _storage = const FlutterSecureStorage();

  AuthApi({String? baseUrl}) : baseUrl = baseUrl ?? 'http://127.0.0.1:5000';

  Future<Map<String, dynamic>> register(String email, String password) async {
    final uri = Uri.parse('$baseUrl/auth/register');
    final resp = await http.post(uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}));
    return _decode(resp);
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final uri = Uri.parse('$baseUrl/auth/login');
    final resp = await http.post(uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}));
    final data = _decode(resp);
    if (resp.statusCode == 200 && data['access_token'] != null) {
      await _storage.write(key: 'access_token', value: data['access_token']);
    }
    return data;
  }

  Future<Map<String, dynamic>> me() async {
    final token = await _storage.read(key: 'access_token');
    final uri = Uri.parse('$baseUrl/auth/me');
    final resp = await http.get(uri, headers: _authHeaders(token));
    return _decode(resp);
  }

  Future<Map<String, dynamic>> logout() async {
    final token = await _storage.read(key: 'access_token');
    final uri = Uri.parse('$baseUrl/auth/logout');
    final resp = await http.post(uri, headers: _authHeaders(token));
    if (resp.statusCode == 200) {
      await _storage.delete(key: 'access_token');
    }
    return _decode(resp);
  }

  Map<String, String> _authHeaders(String? token) {
    final headers = {'Content-Type': 'application/json'};
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Map<String, dynamic> _decode(http.Response resp) {
    Map<String, dynamic> body;
    try {
      body = jsonDecode(resp.body) as Map<String, dynamic>;
    } catch (_) {
      body = {'error': 'Invalid JSON response'};
    }
    body['status_code'] = resp.statusCode;
    return body;
  }
}

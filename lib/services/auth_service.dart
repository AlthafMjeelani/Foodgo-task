import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthService {
  static const _loginUrl = 'https://api.gulika.app/api/login/';

  Future<void> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(_loginUrl),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) return;

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    throw AuthException(
      decoded['detail'] as String? ?? 'Unable to login. Please try again.',
    );
  }
}

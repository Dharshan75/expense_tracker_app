import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  Future<bool> register(
      String username,
      String email,
      String password,
      ) async {

    final response = await http.post(
      Uri.parse('http://10.0.2.2:8080/api/users/register'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password,
      }),
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    return response.statusCode == 200 || response.statusCode == 201;
  }
  Future<String?> login(
      String email,
      String password,
      ) async {

    final response = await http.post(
      Uri.parse('http://192.168.0.100:8080/api/users/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    print("Login Status: ${response.statusCode}");
    print("Login Response: ${response.body}");

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return data['token'];
    }

    return null;
  }
}
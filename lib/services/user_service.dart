import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UserService {

  final String baseUrl =
      "http://192.168.0.100:8080/api/users";

  Future<bool> changePassword(
      String currentPassword,
      String newPassword) async {

    final prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.put(

      Uri.parse(
        "$baseUrl/change-password",
      ),

      headers: {

        "Authorization": "Bearer $token",

        "Content-Type": "application/json",

      },

      body: jsonEncode({

        "currentPassword": currentPassword,

        "newPassword": newPassword,

      }),

    );

    print(response.statusCode);
    print(response.body);

    return response.statusCode == 200;

  }

}
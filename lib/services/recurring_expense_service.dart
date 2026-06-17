import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/recurring_expense.dart';

class RecurringExpenseService {

  final String baseUrl =
      "http://192.168.0.100:8080/api/recurring-expenses";

  // ==========================
  // GET ALL
  // ==========================
  Future<List<RecurringExpense>>
  getRecurringExpenses() async {

    final prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print("GET Status = ${response.statusCode}");
    print("GET Body = ${response.body}");


    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map(
            (expense) =>
            RecurringExpense.fromJson(expense),
      )
          .toList();

    }

    return [];

  }

  // ==========================
  // CREATE
  // ==========================
  Future<bool> createRecurringExpense(

      String title,
      String category,
      double amount,
      String frequency) async {

    final prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.post(

      Uri.parse(baseUrl),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

      body: jsonEncode({

        "title": title,
        "category": category,
        "amount": amount,
        "frequency": frequency,

      }),

    );
    print(response.statusCode);
    print(response.body);

    return response.statusCode == 200 ||
        response.statusCode == 201;

  }
  Future<bool> deleteRecurringExpense(
      String id) async {

    final prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.delete(

      Uri.parse("$baseUrl/$id"),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

    );
    print(response.statusCode);
    print(response.body);
    return response.statusCode == 200 ||
        response.statusCode == 204;

  }
  Future<bool> updateRecurringExpense(

      String id,
      String title,
      String category,
      double amount,
      String frequency) async {

    final prefs =
    await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.put(

      Uri.parse("$baseUrl/$id"),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

      body: jsonEncode({

        "title": title,
        "category": category,
        "amount": amount,
        "frequency": frequency,

      }),

    );

    return response.statusCode == 200;

  }

}
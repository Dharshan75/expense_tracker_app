import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/budget_usage.dart';

class BudgetService {

  final String baseUrl =
      "http://10.0.2.2:8080/api/budgets";

  // ==========================
  // GET BUDGET USAGE
  // ==========================
  Future<List<BudgetUsage>> getBudgetUsage() async {

    final prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.get(

      Uri.parse("$baseUrl/usage"),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map(
            (budget) =>
            BudgetUsage.fromJson(budget),
      )
          .toList();
    }

    return [];

  }

  // ==========================
  // CREATE BUDGET
  // ==========================
  Future<bool> createBudget(

      String category,
      double amount,
      int month,
      int year) async {

    final prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    final response = await http.post(

      Uri.parse(baseUrl),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

      body: jsonEncode({

        "category": category,
        "amount": amount,
        "month": month,
        "year": year,

      }),

    );

    print(response.statusCode);
    print(response.body);

    return response.statusCode == 200 ||
        response.statusCode == 201;

  }

}
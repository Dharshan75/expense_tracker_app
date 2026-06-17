import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class ExpenseService {

  final String baseUrl = "http://192.168.0.100:8080/api/expenses";
  Future<bool> addExpense(
      String title,
      double amount,
      String category,
      ) async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.post(

      Uri.parse(baseUrl),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

      body: jsonEncode({

        "title": title,
        "amount": amount,
        "category": category,

      }),

    );
    print(response.statusCode);
    print(response.body);
    return response.statusCode == 200 ||
        response.statusCode == 201;

  }

  Future<List<Expense>> getExpenses({
    int page = 0,
    int size = 20,
  }) async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(

      Uri.parse(
        "$baseUrl?page=$page&size=$size",
      ),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((expense) => Expense.fromJson(expense))
          .toList();
    }

    return [];
  }
  Future<double> getTotalExpense() async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse("$baseUrl/total"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return double.parse(response.body);
    }

    return 0;
  }
  Future<double> getDailyExpense() async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final today = DateTime.now();

    final date =
        "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

    final response = await http.get(
      Uri.parse("$baseUrl/daily?date=$date"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return double.parse(response.body);
    }

    return 0;
  }
  Future<double> getWeeklyExpense() async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse("$baseUrl/weekly"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return double.parse(response.body);
    }

    return 0;
  }
  Future<double> getMonthlyExpense() async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final now = DateTime.now();

    final response = await http.get(
      Uri.parse(
        "$baseUrl/monthly?month=${now.month}&year=${now.year}",
      ),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return double.parse(response.body);
    }

    return 0;
  }
  Future<Map<String, dynamic>> getCategorySummary() async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse("$baseUrl/category-summary"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return {};
  }
  Future<bool> deleteExpense(int id) async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.delete(

      Uri.parse("$baseUrl/$id"),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },
    );

    return response.statusCode == 200;
  }
  Future<bool> updateExpense(
      int id,
      String title,
      double amount,
      String category,
      ) async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.put(

      Uri.parse("$baseUrl/$id"),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },

      body: jsonEncode({

        "title": title,
        "amount": amount,
        "category": category,

      }),
    );

    return response.statusCode == 200;
  }
  Future<List<Expense>> searchExpenses(String keyword) async {

    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(

      Uri.parse("$baseUrl/search?keyword=$keyword"),

      headers: {

        "Authorization": "Bearer $token",
        "Content-Type": "application/json",

      },
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((expense) => Expense.fromJson(expense))
          .toList();
    }

    return [];
  }
}
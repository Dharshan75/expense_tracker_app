import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/login_screen.dart';
import '../../services/report_service.dart';
import '../../services/expense_service.dart';
import '../../models/expense.dart';
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
  final ExpenseService expenseService =
  ExpenseService();

  final ReportService reportService =
  ReportService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
      ),

        body: SafeArea(
          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),

            child: Column(

              mainAxisSize: MainAxisSize.min,

          children: [

            const CircleAvatar(

              radius: 45,

              child: Icon(
                Icons.person,
                size: 45,
              ),

            ),

            const SizedBox(height: 15),

            const Text(

              "UXIFY User",

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),

            ),

            const SizedBox(height: 30),

            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.dark_mode,
                ),

                title: const Text(
                  "Dark Mode",
                ),

                trailing: const Icon(
                  Icons.arrow_forward_ios,
                ),

              ),

            ),

            const SizedBox(height: 10),

            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.currency_rupee,
                ),

                title: const Text(
                  "Currency",
                ),

                subtitle: const Text(
                  "INR",
                ),

              ),

            ),

            const SizedBox(height: 10),

            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.picture_as_pdf,
                ),

                title: const Text(
                  "Export Expenses",
                ),


              ),

            ),

            const SizedBox(height: 10),

            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.info_outline,
                ),

                title: const Text(
                  "About UXIFY",
                ),

              ),

            ),

            const SizedBox(height: 10),

            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.logout,
                ),

                title: const Text(
                  "Logout",
                ),

                onTap: () async {

                  final prefs =
                  await SharedPreferences.getInstance();

                  await prefs.clear();

                  if (context.mounted) {

                    Navigator.pushAndRemoveUntil(

                      context,

                      MaterialPageRoute(

                        builder: (_) =>
                        const LoginScreen(),

                      ),

                          (route) => false,

                    );

                  }

                },

              ),

            ),

            const SizedBox(height: 30),

            const Text(
              "UXIFY v1.0",


              style: TextStyle(
                color: Colors.grey,
              ),

            ),

          ],

        ),
              ),
      ),

    );
  }
}
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/login_screen.dart';
import '../../models/expense.dart';
import '../../services/expense_service.dart';
import '../../services/report_service.dart';
import 'change_password_screen.dart';
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  final ExpenseService expenseService =
  ExpenseService();

  final ReportService reportService =
  ReportService();
  @override
  Widget build(BuildContext context) {

    return SafeArea(

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Settings",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.person,
                  color: Colors.deepPurple,
                ),
                title: const Text("Profile"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.dark_mode,
                  color: Colors.deepPurple,
                ),
                title: const Text("Dark Mode"),
                trailing: Switch(
                  value: false,
                  onChanged: (value) {},
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.notifications,
                  color: Colors.deepPurple,
                ),
                title: const Text("Notifications"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.file_download,
                  color: Colors.deepPurple,
                ),
                title: const Text("Export Expenses"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {

                  showModalBottomSheet(

                    context: context,

                    builder: (context) {

                      return Column(

                        mainAxisSize: MainAxisSize.min,

                        children: [

                          ListTile(

                            leading: const Icon(Icons.picture_as_pdf),

                            title: const Text("Export PDF"),

                            onTap: () async {

                              Navigator.pop(context);

                              List<Expense> expenses =
                              await expenseService.getExpenses();

                              await reportService.exportPdf(expenses);

                            },

                          ),

                          ListTile(

                            leading: const Icon(Icons.table_chart),

                            title: const Text("Export CSV"),

                            onTap: () async {

                              Navigator.pop(context);

                              List<Expense> expenses =
                              await expenseService.getExpenses();

                              await reportService.exportCsv(expenses);

                            },

                          ),

                        ],

                      );

                    },

                  );

                },
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.lock,
                  color: Colors.deepPurple,
                ),
                title: const Text("Change Password"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (_) =>
                      const ChangePasswordScreen(),

                    ),

                  );

                },
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),

                onPressed: () async {

                  final prefs = await SharedPreferences.getInstance();

                  await prefs.remove("token");
                  if (!mounted) return;
                  Navigator.pushAndRemoveUntil(

                    context,

                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),

                        (route) => false,

                  );
                },

                icon: const Icon(Icons.logout),

                label: const Text("Logout"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
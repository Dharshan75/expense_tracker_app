import 'package:flutter/material.dart';

import '../expenses/expenses_screen.dart';
import '../analytics/analytics_screen.dart';
import '../settings/settings_screen.dart';

import '../../widgets/summary_card.dart';
import '../../services/expense_service.dart';
import '../../models/expense.dart';
import '../budget/budget_screen.dart';
import '../../services/report_service.dart';
import '../recurring/recurring_screen.dart';
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;
  double totalExpense = 0;
  double dailyExpense = 0;

  final ExpenseService expenseService = ExpenseService();
  final ReportService reportService = ReportService();
  List<Expense> recentExpenses = [];

  @override
  void initState() {
    super.initState();
    loadRecentExpenses();
    loadDashboardData();
  }

  Future<void> loadRecentExpenses() async {
    List<Expense> expenses = await expenseService.getExpenses();

    setState(() {
      recentExpenses = expenses.take(3).toList();
    });
  }
  Future<void> loadDashboardData() async {

    double total = await expenseService.getTotalExpense();
    double daily = await expenseService.getDailyExpense();

    setState(() {

      totalExpense = total;
      dailyExpense = daily;

    });
  }
  String getGreeting() {

    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning 👋";
    }

    if (hour < 17) {
      return "Good Afternoon 👋";
    }

    return "Good Evening 👋";

  }
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [

      // HOME
      SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(

                getGreeting(),

                style: const TextStyle(

                  fontSize: 28,
                  fontWeight: FontWeight.bold,

                ),

              ),

              const SizedBox(height: 5),

              Text(
                "Welcome back",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: SummaryCard(
                      title: "Total Expenses",
                      value: "₹${totalExpense.toStringAsFixed(0)}",
                      icon: Icons.account_balance_wallet,
                      subtitle: "This Month",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: SummaryCard(
                      title: "Daily Average",
                      value: "₹${dailyExpense.toStringAsFixed(0)}",
                      icon: Icons.bar_chart,
                      subtitle: "Today",
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 35),

              const Text(

                "Recent Expenses",

                style: TextStyle(

                  fontSize: 22,
                  fontWeight: FontWeight.bold,

                ),

              ),
              const SizedBox(height: 15),

              Expanded(
                child: ListView.builder(

                  itemCount: recentExpenses.length,

                  itemBuilder: (context, index) {

                    Expense expense = recentExpenses[index];

                    return Card(

                      child: ListTile(

                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFFE9DFFF),

                          child: Icon(
                            Icons.category,
                            color: Colors.deepPurple,
                          ),
                        ),

                        title: Text(expense.title),

                        subtitle: Text(expense.category),

                        trailing: Text(
                          "₹${expense.amount.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

            ],
          ),
        ),
      ),

      const ExpensesScreen(),

      const AnalyticsScreen(),

      const BudgetScreen(),

      const RecurringScreen(),

      const SettingsScreen(),

    ];

    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        selectedItemColor: Colors.deepPurple,

        unselectedItemColor: Colors.grey,

        backgroundColor: Colors.white,

        type: BottomNavigationBarType.fixed,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        onTap: (index) {

          setState(() {

            currentIndex = index;

          });

        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Expenses",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Analytics",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "Budget",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.repeat),
            label: "Recurring",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),

        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../services/expense_service.dart';
import 'package:fl_chart/fl_chart.dart';

import '../chart/chart_screen.dart';
class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {

  final ExpenseService expenseService = ExpenseService();
  Map<String, dynamic> categorySummary = {};
  final Map<String, IconData> categoryIcons = {

    "Food": Icons.restaurant,

    "Travel": Icons.flight,

    "Shopping": Icons.shopping_bag,

    "Entertainment": Icons.movie,

    "Fuel": Icons.local_gas_station,

    "Health": Icons.favorite,

    "Education": Icons.school,

    "Friends": Icons.people,

  };
  List<PieChartSectionData> getPieSections() {

    List<PieChartSectionData> sections = [];

    categorySummary.forEach((category, amount) {

      sections.add(

        PieChartSectionData(

          value: amount.toDouble(),

          title: "",

          radius: 80,

        ),
      );
    });

    return sections;
  }
  double weeklyExpense = 0;
  double monthlyExpense = 0;

  @override
  void initState() {
    super.initState();
    loadAnalytics();
  }

  Future<void> loadAnalytics() async {

    double weekly = await expenseService.getWeeklyExpense();
    double monthly = await expenseService.getMonthlyExpense();

    setState(() {

      weeklyExpense = weekly;
      monthlyExpense = monthly;

    });
    Map<String, dynamic> categories =
    await expenseService.getCategorySummary();

    setState(() {

      weeklyExpense = weekly;
      monthlyExpense = monthly;
      categorySummary = categories;

    });
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(


      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          20,
          20,
          20,
          5,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Analytics",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_view_week,
                  color: Colors.deepPurple,
                ),

                title: const Text("This Week"),

                trailing: Text(
                  "₹${weeklyExpense.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_month,
                  color: Colors.deepPurple,
                ),

                title: const Text("This Month"),

                trailing: Text(
                  "₹${monthlyExpense.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),



            const Text(
              "Category Breakdown",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(

              child: Column(

                children: [

                  Expanded(

                    child: ListView.builder(

                      itemCount: categorySummary.length,

                      itemBuilder: (context, index) {

                        String category =
                        categorySummary.keys.elementAt(index);

                        double amount =
                        categorySummary[category].toDouble();

                        return Card(

                          child: ListTile(

                            leading: Icon(
                              categoryIcons[category] ?? Icons.category,
                              color: Colors.deepPurple,
                            ),

                            title: Text(category),

                            trailing: Text(
                              "₹${amount.toStringAsFixed(0)}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),

                          ),

                        );

                      },

                    ),

                  ),

                  const SizedBox(height: 1),

                  SizedBox(
                    height: 50,
                    width: double.infinity,

                    child: ElevatedButton.icon(

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) => const ChartScreen(),

                          ),

                        );

                      },

                      icon: const Icon(Icons.pie_chart),

                      label: const Text(
                        "View Spending Chart",
                      ),

                    ),

                  ),

                ],

              ),

            ),

          ],
        ),
      ),
    );
  }
}
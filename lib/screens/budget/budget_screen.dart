import 'package:flutter/material.dart';
import '../../models/budget_usage.dart';
import '../../services/budget_service.dart';
import 'add_budget_screen.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {

  final BudgetService budgetService = BudgetService();

  List<BudgetUsage> budgets = [];

  @override
  void initState() {
    super.initState();
    loadBudgets();
  }

  Future<void> loadBudgets() async {

    List<BudgetUsage> data =
    await budgetService.getBudgetUsage();

    setState(() {

      budgets = data;

    });

  }

  Color getColor(double percentage) {

    if (percentage >= 100) {
      return Colors.red;
    }

    if (percentage >= 80) {
      return Colors.orange;
    }

    return Colors.green;

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: budgets.isEmpty

          ? const Center(
        child: Text(
          "No budgets found",
          style: TextStyle(fontSize: 20),
        ),
      )

          : ListView.builder(

        itemCount: budgets.length,

        itemBuilder: (context, index) {

          BudgetUsage budget = budgets[index];

          return Card(

            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

            child: Padding(

              padding: const EdgeInsets.all(16),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Text(

                        budget.category,

                        style: const TextStyle(

                          fontSize: 20,
                          fontWeight: FontWeight.bold,

                        ),

                      ),

                      Text(

                        "₹${budget.spentAmount.toStringAsFixed(0)} / ₹${budget.budgetAmount.toStringAsFixed(0)}",

                        style: const TextStyle(

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                    ],

                  ),

                  const SizedBox(height: 15),

                  LinearProgressIndicator(

                    value: budget.percentageUsed / 100,

                    color: getColor(
                      budget.percentageUsed,
                    ),

                    minHeight: 10,

                  ),

                  const SizedBox(height: 10),

                  Text(

                    "${budget.percentageUsed.toStringAsFixed(1)}% used",

                    style: TextStyle(
                      color: getColor(
                        budget.percentageUsed,
                      ),
                    ),

                  ),

                ],

              ),

            ),

          );

        },

      ),

      floatingActionButton: FloatingActionButton(

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) => const AddBudgetScreen(),

            ),

          ).then((value) {

            if (value == true) {

              loadBudgets();

            }

          });

        },

        child: const Icon(Icons.add),

      ),

    );

  }

}
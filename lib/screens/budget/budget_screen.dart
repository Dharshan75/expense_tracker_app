import 'package:flutter/material.dart';
import '../../models/budget_usage.dart';
import '../../services/budget_service.dart';
import 'add_budget_screen.dart';
import '../../models/budget_alert.dart';
import 'edit_budget_screen.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {

  final BudgetService budgetService = BudgetService();

  List<BudgetUsage> budgets = [];
  List<BudgetAlert> alerts = [];
  @override
  void initState() {
    super.initState();
    loadBudgets();
  }

  Future<void> loadBudgets() async {

    List<BudgetUsage> budgetData =
    await budgetService.getBudgetUsage();

    List<BudgetAlert> alertData =
    await budgetService.getBudgetAlerts();

    setState(() {

      budgets = budgetData;

      alerts = alertData;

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

        body: SafeArea(

          child: Column(
        children: [

          if (alerts.isNotEmpty)

          Padding(

        padding: const EdgeInsets.only(
        top: 10,
          left: 12,
          right: 12,
        ),

      child: SizedBox(

        height: 90,

              child: ListView(

                padding: const EdgeInsets.all(12),

                children: alerts.map((alert) {

                  return Card(

                    color: alert.exceeded
                        ? Colors.red.shade100
                        : Colors.orange.shade100,

                    child: ListTile(

                      leading: Icon(

                        alert.exceeded
                            ? Icons.warning
                            : Icons.notifications,

                        color: alert.exceeded
                            ? Colors.red
                            : Colors.orange,

                      ),

                      title: Text(

                        "${alert.category} ${alert.message} "
                            "(${alert.percentageUsed.toStringAsFixed(0)}%)",

                      ),

                    ),

                  );

                }).toList(),

              ),

            ),
          ),
          Expanded(

            child: budgets.isEmpty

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

                return GestureDetector(

                  onLongPress: () {

                    showModalBottomSheet(

                      context: context,

                      builder: (_) {

                        return Column(

                          mainAxisSize: MainAxisSize.min,

                          children: [

                            ListTile(

                              leading: const Icon(Icons.edit),

                              title: const Text("Edit Budget"),

                              onTap: () {

                                Navigator.pop(context);

                                Navigator.push(

                                  this.context,

                                  MaterialPageRoute(

                                    builder: (_) =>

                                        EditBudgetScreen(

                                          budget: budget,

                                        ),

                                  ),

                                ).then((value) {

                                  if (value == true) {

                                    loadBudgets();

                                  }

                                });

                              },

                            ),

                            ListTile(

                              leading: const Icon(

                                Icons.delete,

                                color: Colors.red,

                              ),

                              title: const Text(

                                "Delete Budget",

                                style: TextStyle(

                                  color: Colors.red,

                                ),

                              ),

                              onTap: () async {

                                Navigator.pop(context);

                                bool success =
                                await budgetService.deleteBudget(
                                  budget.id,
                                );

                                if (success) {

                                  loadBudgets();

                                }

                              },

                            ),

                          ],

                        );

                      },

                    );

                  },

                  child: Card(

                    margin: const EdgeInsets.symmetric(

                      horizontal: 16,
                      vertical: 8,

                    ),

                    child: Padding(

                      padding: const EdgeInsets.all(16),

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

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

                            value:
                            budget.percentageUsed / 100,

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

                  ),

                );

              },

            ),

          ),
        ],

          ),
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
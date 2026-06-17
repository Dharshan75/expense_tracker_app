import 'package:flutter/material.dart';

import '../../models/recurring_expense.dart';
import '../../services/recurring_expense_service.dart';
import 'add_recurring_expense_screen.dart';
import 'edit_recurring_expense_screen.dart';

class RecurringScreen extends StatefulWidget {
  const RecurringScreen({super.key});

  @override
  State<RecurringScreen> createState() =>
      _RecurringScreenState();
}

class _RecurringScreenState
    extends State<RecurringScreen> {

  final RecurringExpenseService
  recurringExpenseService =
  RecurringExpenseService();

  List<RecurringExpense> expenses = [];

  @override
  void initState() {
    super.initState();
    loadRecurringExpenses();
  }

  Future<void> loadRecurringExpenses() async {

    List<RecurringExpense> data =
    await recurringExpenseService
        .getRecurringExpenses();

    print("Loaded ${data.length} recurring expenses");

    setState(() {
      expenses = data;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Recurring Expenses",
        ),
      ),

      body: expenses.isEmpty

          ? const Center(
        child: Text(
          "No recurring expenses",
        ),
      )

          : ListView.builder(

        itemCount: expenses.length,

        itemBuilder: (context, index) {

          RecurringExpense expense =
          expenses[index];

          return Card(

            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

            child: ListTile(

              leading: const CircleAvatar(
                child: Icon(Icons.repeat),
              ),

              title: Text(expense.title),

              subtitle: Text(
                "${expense.category} • ${expense.frequency}",
              ),

              trailing: Row(

                mainAxisSize: MainAxisSize.min,

                children: [

                  Text(
                    "₹${expense.amount.toStringAsFixed(0)}",
                  ),
                  IconButton(

                    icon: const Icon(
                      Icons.edit,
                      color: Colors.blue,
                    ),

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              EditRecurringExpenseScreen(
                                expense: expense,
                              ),

                        ),

                      ).then((value) {

                        if (value == true) {

                          loadRecurringExpenses();

                        }

                      });

                    },

                  ),
                  IconButton(

                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),

                    onPressed: () async {

                      bool confirm = await showDialog(

                        context: context,

                        builder: (context) {

                          return AlertDialog(

                            title: const Text(
                              "Delete Recurring Expense",
                            ),

                            content: const Text(
                              "Are you sure you want to delete this recurring expense?",
                            ),

                            actions: [

                              TextButton(

                                onPressed: () {

                                  Navigator.pop(
                                    context,
                                    false,
                                  );

                                },

                                child: const Text("Cancel"),

                              ),

                              ElevatedButton(

                                onPressed: () {

                                  Navigator.pop(
                                    context,
                                    true,
                                  );

                                },

                                child: const Text("Delete"),

                              ),

                            ],

                          );

                        },

                      ) ?? false;

                      if (confirm) {

                        bool success =
                        await recurringExpenseService
                            .deleteRecurringExpense(
                            expense.id);

                        if (success) {

                          expenses.removeAt(index);

                          setState(() {});

                        }

                      }

                    },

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

              builder: (_) =>
              const AddRecurringExpenseScreen(),

            ),

          ).then((value) {

            if (value == true) {

              loadRecurringExpenses();

            }

          });

        },

        child: const Icon(Icons.add),

      ),
    );

  }

}
import 'package:flutter/material.dart';

import '../../services/recurring_expense_service.dart';

class AddRecurringExpenseScreen
    extends StatefulWidget {

  const AddRecurringExpenseScreen({
    super.key,
  });

  @override
  State<AddRecurringExpenseScreen>
  createState() =>
      _AddRecurringExpenseScreenState();
}

class _AddRecurringExpenseScreenState
    extends State<AddRecurringExpenseScreen> {

  final RecurringExpenseService service =
  RecurringExpenseService();

  final titleController =
  TextEditingController();

  final amountController =
  TextEditingController();

  String category = "Food";

  String frequency = "MONTHLY";

  final categories = [

    "Food",
    "Travel",
    "Shopping",
    "Entertainment",
    "Fuel",
    "Health",
    "Education",

  ];

  final frequencies = [

    "WEEKLY",
    "MONTHLY",
    "YEARLY",

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Add Recurring Expense",
        ),
      ),

        body: SafeArea(
          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

            TextField(

              controller: titleController,

              decoration: const InputDecoration(

                labelText: "Title",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(

              value: category,

              items: categories.map(

                    (value) => DropdownMenuItem(

                  value: value,

                  child: Text(value),

                ),

              ).toList(),

              onChanged: (value) {

                setState(() {

                  category = value!;

                });

              },

            ),

            const SizedBox(height: 20),

            TextField(

              controller: amountController,

              keyboardType:
              TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Amount",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(

              value: frequency,

              items: frequencies.map(

                    (value) => DropdownMenuItem(

                  value: value,

                  child: Text(value),

                ),

              ).toList(),

              onChanged: (value) {

                setState(() {

                  frequency = value!;

                });

              },

            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  bool success =
                  await service
                      .createRecurringExpense(

                    titleController.text,

                    category,

                    double.parse(
                      amountController.text,
                    ),

                    frequency,

                  );

                  if (success && mounted) {

                    Navigator.pop(
                      context,
                      true,
                    );

                  }

                },

                child: const Text(
                  "Save",
                ),

              ),

            ),

          ],

        ),
          ),
      ),

    );

  }

}
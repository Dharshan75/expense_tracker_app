import 'package:flutter/material.dart';

import '../../models/recurring_expense.dart';
import '../../services/recurring_expense_service.dart';

class EditRecurringExpenseScreen extends StatefulWidget {

  final RecurringExpense expense;

  const EditRecurringExpenseScreen({
    super.key,
    required this.expense,
  });

  @override
  State<EditRecurringExpenseScreen> createState() =>
      _EditRecurringExpenseScreenState();
}

class _EditRecurringExpenseScreenState
    extends State<EditRecurringExpenseScreen> {

  final service = RecurringExpenseService();

  late TextEditingController titleController;
  late TextEditingController amountController;

  late String category;
  late String frequency;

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
  void initState() {

    super.initState();

    titleController =
        TextEditingController(
            text: widget.expense.title);

    amountController =
        TextEditingController(
            text: widget.expense.amount.toString());

    category = widget.expense.category;
    frequency = widget.expense.frequency;

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Edit Recurring Expense",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: titleController,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  bool success =
                  await service
                      .updateRecurringExpense(

                    widget.expense.id,

                    titleController.text,

                    category,

                    double.parse(
                        amountController.text),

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
                  "Update",
                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}
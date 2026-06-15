import 'package:flutter/material.dart';
import '../../models/expense.dart';
import '../../services/expense_service.dart';
import 'edit_expense_screen.dart';

class EditExpenseScreen extends StatefulWidget {

  final Expense expense;

  const EditExpenseScreen({
    super.key,
    required this.expense,
  });

  @override
  State<EditExpenseScreen> createState() => _EditExpenseScreenState();
}

class _EditExpenseScreenState extends State<EditExpenseScreen> {

  final ExpenseService expenseService = ExpenseService();

  late TextEditingController titleController;
  late TextEditingController amountController;
  late TextEditingController categoryController;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(text: widget.expense.title);

    amountController =
        TextEditingController(
          text: widget.expense.amount.toStringAsFixed(0),
        );

    categoryController =
        TextEditingController(text: widget.expense.category);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Edit Expense"),
      ),

      body: Padding(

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

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: categoryController,
              decoration: const InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  bool success =
                  await expenseService.updateExpense(

                    widget.expense.id,

                    titleController.text,

                    double.parse(amountController.text),

                    categoryController.text,
                  );

                  if (success && mounted) {

                    Navigator.pop(context, true);

                  }
                },

                child: const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
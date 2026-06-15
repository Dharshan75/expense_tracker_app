import 'package:flutter/material.dart';
import '../../services/expense_service.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final categoryController = TextEditingController();
  final List<String> categories = [
    "Food",
    "Travel",
    "Shopping",
    "Entertainment",
    "Health",
    "Education",
    "Bills",
    "Salary",
    "Investment",
    "Fuel",
    "Groceries",
  ];
  final ExpenseService expenseService = ExpenseService();
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Expense"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Expanded(
                  child: Autocomplete<String>(

                    optionsBuilder: (TextEditingValue textEditingValue) {

                      if (textEditingValue.text.isEmpty) {
                        return categories;
                      }

                      return categories.where(
                            (category) => category.toLowerCase().contains(
                          textEditingValue.text.toLowerCase(),
                        ),
                      );
                    },

                    onSelected: (String selection) {
                      categoryController.text = selection;
                    },

                    fieldViewBuilder: (
                        context,
                        textEditingController,
                        focusNode,
                        onFieldSubmitted,
                        ) {

                      return TextField(
                        controller: textEditingController,
                        focusNode: focusNode,
                        decoration: InputDecoration(
                          labelText: "Category",
                          border: const OutlineInputBorder(),

                          suffixIcon: IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {

                              // Create category popup later

                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),


              ],
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {

                  bool success = await expenseService.addExpense(

                    titleController.text,

                    double.parse(amountController.text),

                    categoryController.text,

                  );

                  if (success) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Expense Added Successfully"),
                      ),
                    );

                    Navigator.pop(context);

                  } else {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Failed to Add Expense"),
                      ),
                    );

                  }

                },
                child: Text("Save Expense"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
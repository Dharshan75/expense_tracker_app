import 'package:flutter/material.dart';
import '../../services/budget_service.dart';

class AddBudgetScreen extends StatefulWidget {
  const AddBudgetScreen({super.key});

  @override
  State<AddBudgetScreen> createState() =>
      _AddBudgetScreenState();
}

class _AddBudgetScreenState
    extends State<AddBudgetScreen> {

  final BudgetService budgetService = BudgetService();

  String selectedCategory = "Food";

  final List<String> categories = [
    "Food",
    "Travel",
    "Shopping",
    "Entertainment",
    "Fuel",
    "Health",
    "Education",
    "Friends",
  ];

  final amountController =
  TextEditingController();

  final monthController =
  TextEditingController(
    text: DateTime.now().month.toString(),
  );

  final yearController =
  TextEditingController(
    text: DateTime.now().year.toString(),
  );

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Budget"),
      ),

        body: SafeArea(
          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

            Autocomplete<String>(

              optionsBuilder: (TextEditingValue textEditingValue) {

                if (textEditingValue.text.isEmpty) {
                  return categories;
                }

                return categories.where(

                      (category) => category
                      .toLowerCase()
                      .contains(
                    textEditingValue.text.toLowerCase(),
                  ),

                );

              },

              onSelected: (value) {

                selectedCategory = value;

              },

              fieldViewBuilder:

                  (context,
                  controller,
                  focusNode,
                  onEditingComplete) {

                return TextField(

                  controller: controller,

                  focusNode: focusNode,

                  decoration: const InputDecoration(

                    labelText: "Category",

                    border: OutlineInputBorder(),

                  ),

                );

              },

            ),

            const SizedBox(height: 20),

            TextField(

              controller: amountController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Budget Amount",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            TextField(

              controller: monthController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Month",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            TextField(

              controller: yearController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Year",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  bool success =
                  await budgetService.createBudget(

                    selectedCategory,

                    double.parse(
                      amountController.text,
                    ),

                    int.parse(
                      monthController.text,
                    ),

                    int.parse(
                      yearController.text,
                    ),

                  );

                  if (!mounted) return;

                  if (success) {

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(

                        content: Text(
                          "Budget created successfully",
                        ),

                      ),

                    );

                    Navigator.pop(context, true);

                  } else {

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(

                        content: Text(
                          "Budget already exists for this category and month",
                        ),

                        backgroundColor: Colors.red,

                      ),

                    );

                  }

                },

                child: const Text(
                  "Create Budget",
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

import 'package:flutter/material.dart';
import '../../models/budget_usage.dart';
import '../../services/budget_service.dart';

class EditBudgetScreen extends StatefulWidget {

  final BudgetUsage budget;

  const EditBudgetScreen({
    super.key,
    required this.budget,
  });

  @override
  State<EditBudgetScreen> createState() =>
      _EditBudgetScreenState();
}

class _EditBudgetScreenState
    extends State<EditBudgetScreen> {

  final BudgetService budgetService =
  BudgetService();

  late TextEditingController amountController;

  @override
  void initState() {

    super.initState();

    amountController = TextEditingController(

      text: widget.budget.budgetAmount
          .toStringAsFixed(0),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Edit Budget",
        ),

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              enabled: false,

              decoration: InputDecoration(

                labelText: widget.budget.category,

                border:
                const OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            TextField(

              controller: amountController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText: "Budget Amount",

                border:
                OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  bool success =
                  await budgetService.updateBudget(

                    widget.budget.id,

                    double.parse(
                      amountController.text,
                    ),

                    DateTime.now().month,

                    DateTime.now().year,

                    widget.budget.category,

                  );

                  if (!mounted) return;

                  if (success) {

                    Navigator.pop(
                      context,
                      true,
                    );

                  }

                },

                child: const Text(
                  "Save Changes",
                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}
import 'package:flutter/material.dart';
import '../../models/expense.dart';
import '../../services/expense_service.dart';
import 'add_expense_screen.dart';
import 'edit_expense_screen.dart';

class ExpensesScreen extends StatefulWidget {

  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() =>
      _ExpensesScreenState();

}
class _ExpensesScreenState extends State<ExpensesScreen> {

  final ExpenseService expenseService = ExpenseService();

  List<Expense> expenses = [];

  final TextEditingController searchController =
  TextEditingController();

  final ScrollController scrollController =
  ScrollController();

  int currentPage = 0;

  bool isLoadingMore = false;

  bool hasMore = true;

  final Map<String, IconData> categoryIcons = {

    "Food": Icons.restaurant,
    "Travel": Icons.flight,
    "Shopping": Icons.shopping_bag,
    "Entertainment": Icons.movie,
    "Fuel": Icons.local_gas_station,
    "Health": Icons.favorite,
    "Education": Icons.school,

  };

  @override
  void initState() {

    super.initState();

    loadExpenses();

    scrollController.addListener(() {

      if (

      scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200 &&

          !isLoadingMore &&

          hasMore) {

        loadMoreExpenses();

      }

    });

  }

  Future<void> loadExpenses() async {

    currentPage = 0;

    hasMore = true;

    List<Expense> data =
    await expenseService.getExpenses(

      page: 0,

      size: 20,

    );

    setState(() {

      expenses = data;

    });

  }

  Future<void> loadMoreExpenses() async {

    isLoadingMore = true;

    currentPage++;

    List<Expense> newExpenses =
    await expenseService.getExpenses(

      page: currentPage,

      size: 20,

    );

    if (newExpenses.isEmpty) {

      hasMore = false;

    } else {

      setState(() {

        expenses.addAll(newExpenses);

      });

    }

    isLoadingMore = false;

  }

  Future<void> searchExpenses(String keyword) async {

    if (keyword.isEmpty) {

      loadExpenses();

      return;

    }

    List<Expense> data =
    await expenseService.searchExpenses(keyword);

    setState(() {

      expenses = data;

    });

  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Column(

          children: [

            Padding(

              padding: const EdgeInsets.all(16),

              child: TextField(

                controller: searchController,

                onChanged: (value) {

                  searchExpenses(value);

                },

                decoration: InputDecoration(

                  prefixIcon: const Icon(Icons.search),

                  hintText: "Search expenses...",

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(

                    borderRadius: BorderRadius.circular(20),

                    borderSide: BorderSide.none,

                  ),

                ),

              ),

            ),

            Expanded(

              child: expenses.isEmpty

                  ? const Center(

                child: Text(

                  "No expenses found",

                  style: TextStyle(fontSize: 20),

                ),

              )

                  : ListView.builder(

                controller: scrollController,

                itemCount: expenses.length +

                    (hasMore ? 1 : 0),

                itemBuilder: (context, index) {

                  if (index == expenses.length) {

                    return const Padding(

                      padding: EdgeInsets.all(20),

                      child: Center(

                        child:

                        CircularProgressIndicator(),

                      ),

                    );

                  }

                  Expense expense = expenses[index];

                  return GestureDetector(

                    onTap: () {

                      showModalBottomSheet(

                        context: context,

                        builder: (context) {

                          return Column(

                            mainAxisSize: MainAxisSize.min,

                            children: [

                              ListTile(

                                leading:
                                const Icon(Icons.edit),

                                title: const Text(
                                  "Edit Expense",
                                ),

                                onTap: () {

                                  Navigator.pop(context);

                                  Future.delayed(

                                    const Duration(
                                      milliseconds: 200,
                                    ),

                                        () {

                                      Navigator.push(

                                        this.context,

                                        MaterialPageRoute(

                                          builder: (_) =>
                                              EditExpenseScreen(
                                                expense:
                                                expense,
                                              ),

                                        ),

                                      ).then((value) {

                                        if (value ==
                                            true) {

                                          loadExpenses();

                                        }

                                      });

                                    },

                                  );

                                },

                              ),

                              ListTile(

                                leading: const Icon(

                                  Icons.delete,

                                  color: Colors.red,

                                ),

                                title: const Text(

                                  "Delete Expense",

                                  style: TextStyle(

                                    color: Colors.red,

                                  ),

                                ),

                                onTap: () async {

                                  Navigator.pop(context);

                                  bool success =
                                  await expenseService
                                      .deleteExpense(
                                      expense.id);

                                  if (success) {

                                    loadExpenses();

                                    ScaffoldMessenger.of(
                                        this.context)
                                        .showSnackBar(

                                      const SnackBar(

                                        content: Text(
                                          "Expense deleted successfully",
                                        ),

                                      ),

                                    );

                                  }

                                },

                              ),

                            ],

                          );

                        },

                      );

                    },

                    child: Card(

                      margin:
                      const EdgeInsets.symmetric(

                        horizontal: 16,

                        vertical: 8,

                      ),

                      child: Padding(

                        padding:
                        const EdgeInsets.all(16),

                        child: Row(

                          children: [

                            CircleAvatar(

                              radius: 25,

                              backgroundColor:
                              Colors.deepPurple
                                  .shade100,

                              child: Icon(

                                categoryIcons[
                                expense.category] ??
                                    Icons.category,

                                color:
                                Colors.deepPurple,

                              ),

                            ),

                            const SizedBox(width: 15),

                            Expanded(

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                                children: [

                                  Text(

                                    expense.title,

                                    style:
                                    const TextStyle(

                                      fontSize: 18,

                                      fontWeight:
                                      FontWeight.bold,

                                    ),

                                  ),

                                  const SizedBox(
                                      height: 5),

                                  Text(

                                    expense.category,

                                    style: TextStyle(

                                      color:
                                      Colors.grey[
                                      600],

                                    ),

                                  ),

                                ],

                              ),

                            ),

                            Text(

                              "₹${expense.amount.toStringAsFixed(0)}",

                              style: TextStyle(

                                fontSize: 18,

                                fontWeight:
                                FontWeight.bold,

                                color: Colors
                                    .deepPurple
                                    .shade400,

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

      floatingActionButton:

      FloatingActionButton(

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) =>
              const AddExpenseScreen(),

            ),

          ).then((_) {

            loadExpenses();

          });

        },

        child: const Icon(Icons.add),

      ),

    );

  }

}
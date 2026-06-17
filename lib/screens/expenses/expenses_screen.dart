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
  String selectedSort = "Latest";
  final sortOptions = [

    "Latest",
    "Oldest",
    "Highest Amount",
    "Lowest Amount",

  ];
  List<Expense> expenses = [];

  List<Expense> get filteredExpenses {

    List<Expense> filtered = expenses.where((expense) {

      bool matchesSearch = expense.title
          .toLowerCase()
          .contains(searchText.toLowerCase());

      bool matchesCategory =

          selectedCategory == "All"

              ||

              expense.category == selectedCategory;

      return matchesSearch && matchesCategory;

    }).toList();
    if (selectedSort == "Highest Amount") {

      filtered.sort(
            (a, b) => b.amount.compareTo(a.amount),
      );

    }

    else if (selectedSort == "Lowest Amount") {

      filtered.sort(
            (a, b) => a.amount.compareTo(b.amount),
      );

    }
    return filtered;

  }
  final TextEditingController searchController =
  TextEditingController();

  final ScrollController scrollController =
  ScrollController();


  String searchText = "";

  int currentPage = 0;

  bool isLoadingMore = false;

  bool hasMore = false;
  String selectedCategory = "All";
  List<String> get categories {

    return [

      "All",

      ...expenses
          .map((expense) => expense.category)
          .toSet()
          .toList(),

    ];


  }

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

   // scrollController.addListener(() {

    //  if (

   //   scrollController.position.pixels >=
    //      scrollController.position.maxScrollExtent - 200 &&

    //      !isLoadingMore &&

    //      hasMore) {

    //    loadMoreExpenses();

   //   }

  //  });

  }

  Future<void> loadExpenses() async {

    currentPage = 0;

    hasMore = true;

    List<Expense> data =
    await expenseService.getExpenses(
      page: 0,
      size: 1000,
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

    setState(() {
      isLoadingMore = false;
    });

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


            ),
            TextField(

              controller: searchController,

              decoration: InputDecoration(

                hintText: "Search expenses...",

                prefixIcon: const Icon(Icons.search),

                suffixIcon: IconButton(

                  icon: const Icon(Icons.sort),

                  onPressed: () {

                    showModalBottomSheet(

                      context: context,

                      builder: (_) {

                        return Column(

                          mainAxisSize: MainAxisSize.min,

                          children: [

                            ListTile(

                              title: const Text("Latest"),

                              onTap: () {

                                setState(() {

                                  selectedSort = "Latest";

                                });

                                Navigator.pop(context);

                              },

                            ),

                            ListTile(

                              title: const Text("Oldest"),

                              onTap: () {

                                setState(() {

                                  selectedSort = "Oldest";

                                });

                                Navigator.pop(context);

                              },

                            ),

                            ListTile(

                              title: const Text("Highest Amount"),

                              onTap: () {

                                setState(() {

                                  selectedSort = "Highest Amount";

                                });

                                Navigator.pop(context);

                              },

                            ),

                            ListTile(

                              title: const Text("Lowest Amount"),

                              onTap: () {

                                setState(() {

                                  selectedSort = "Lowest Amount";

                                });

                                Navigator.pop(context);

                              },

                            ),

                          ],

                        );

                      },

                    );

                  },

                ),

                border: const OutlineInputBorder(),

              ),

            ),
            const SizedBox(height: 10),
            Padding(

              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),

              child: Wrap(

                spacing: 10,
                runSpacing: 10,

                children: categories.map((category) {

                  bool isSelected =
                      selectedCategory == category;

                  return ChoiceChip(

                    label: Text(category),

                    selected: isSelected,

                    selectedColor:
                    Colors.deepPurple.shade100,

                    labelStyle: TextStyle(

                      color: isSelected

                          ? Colors.deepPurple

                          : Colors.black,

                      fontWeight: FontWeight.w600,

                    ),

                    onSelected: (value) {

                      setState(() {

                        selectedCategory = category;

                      });

                    },

                  );

                }).toList(),

              ),

            ),

            Padding(

              padding: const EdgeInsets.symmetric(
                horizontal: 16,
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



                itemCount: filteredExpenses.length,


                itemBuilder: (context, index) {


                  Expense expense = filteredExpenses[index];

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
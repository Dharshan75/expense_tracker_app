class RecurringExpense {

  final String id;
  final String title;
  final String category;
  final double amount;
  final String frequency;

  RecurringExpense({

    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.frequency,

  });

  factory RecurringExpense.fromJson(
      Map<String, dynamic> json) {

    return RecurringExpense(

      id: json["id"],

      title: json["title"],

      category: json["category"],

      amount:
      (json["amount"] as num).toDouble(),

      frequency: json["frequency"],

    );

  }

}
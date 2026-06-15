class Expense {
  final int id;
  final String title;
  final double amount;
  final String category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      title: json['title'] ?? '',
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] ?? '',
    );
  }

}
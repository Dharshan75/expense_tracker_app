class BudgetUsage {

  final String id;

  final String category;
  final double budgetAmount;
  final double spentAmount;
  final double remainingAmount;
  final double percentageUsed;
  final bool exceeded;

  BudgetUsage({

    required this.id,

    required this.category,
    required this.budgetAmount,
    required this.spentAmount,
    required this.remainingAmount,
    required this.percentageUsed,
    required this.exceeded,

  });

  factory BudgetUsage.fromJson(
      Map<String, dynamic> json) {

    return BudgetUsage(

      id: json["id"],

      category: json["category"],

      budgetAmount:
      (json["budgetAmount"] as num).toDouble(),

      spentAmount:
      (json["spentAmount"] as num).toDouble(),

      remainingAmount:
      (json["remainingAmount"] as num).toDouble(),

      percentageUsed:
      (json["percentageUsed"] as num).toDouble(),

      exceeded: json["exceeded"],

    );

  }

}
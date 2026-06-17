class BudgetAlert {

  final String category;
  final double percentageUsed;
  final String message;
  final bool exceeded;

  BudgetAlert({

    required this.category,
    required this.percentageUsed,
    required this.message,
    required this.exceeded,

  });

  factory BudgetAlert.fromJson(
      Map<String, dynamic> json) {

    return BudgetAlert(

      category: json["category"],

      percentageUsed:
      (json["percentageUsed"] as num).toDouble(),

      message: json["message"],

      exceeded: json["exceeded"],

    );

  }

}
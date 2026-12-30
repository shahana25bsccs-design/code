/// Represents an expense entry tracked under an event budget.
class ExpenseModel {
  const ExpenseModel({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
  });

  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;

  ExpenseModel copyWith({
    String? title,
    String? category,
    double? amount,
    DateTime? date,
  }) {
    return ExpenseModel(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      date: date ?? this.date,
    );
  }
}

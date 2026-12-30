import 'package:flutter/foundation.dart';

import '../models/models.dart';

/// In-memory state provider for event budget and expense tracking.
class BudgetProvider extends ChangeNotifier {
  BudgetProvider._();

  static final BudgetProvider instance = BudgetProvider._();

  double _totalBudget = 50000;

  final List<ExpenseModel> _expenses = [
    ExpenseModel(
      id: 'exp-1',
      title: 'Flower Garlands & Thoranam',
      category: 'Decoration',
      amount: 3500,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ExpenseModel(
      id: 'exp-2',
      title: 'Sweets & Feast Groceries',
      category: 'Catering',
      amount: 12000,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ExpenseModel(
      id: 'exp-3',
      title: 'Pooja Lamps & Brass Items',
      category: 'Pooja',
      amount: 2800,
      date: DateTime.now(),
    ),
  ];

  double get totalBudget => _totalBudget;

  List<ExpenseModel> get expenses => List.unmodifiable(_expenses);

  double get spentAmount =>
      _expenses.fold(0, (sum, expense) => sum + expense.amount);

  double get remainingBalance => _totalBudget - spentAmount;

  void setBudget(double amount) {
    _totalBudget = amount < 0 ? 0 : amount;
    notifyListeners();
  }

  void addExpense(ExpenseModel expense) {
    _expenses.insert(0, expense);
    notifyListeners();
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}

import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Budget and expense management screen showing total budget, spent amount,
/// remaining balance, and categorized expense entries.
class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  static const List<String> _categories = [
    'Venue',
    'Catering',
    'Decoration',
    'Photography',
    'Shopping',
    'Pooja',
    'Travel',
    'Other',
  ];

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _showSetBudgetDialog(BuildContext context) async {
    final controller = TextEditingController(
      text: BudgetProvider.instance.totalBudget.toStringAsFixed(0),
    );

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set Event Budget'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Total Budget (₹)',
            prefixText: '₹ ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    final amount = double.tryParse(controller.text.trim());
    controller.dispose();
    if (saved == true && amount != null && amount >= 0) {
      BudgetProvider.instance.setBudget(amount);
    }
  }

  Future<void> _showAddExpenseDialog(BuildContext context) async {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    var selectedCategory = _categories.first;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Expense'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Expense Name',
                  hintText: 'e.g., Catering Advance',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: _categories
                    .map(
                      (cat) => DropdownMenuItem<String>(
                        value: cat,
                        child: Text(cat),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() => selectedCategory = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Amount (₹)',
                  prefixText: '₹ ',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    final title = titleController.text.trim();
    final amount = double.tryParse(amountController.text.trim()) ?? 0;
    titleController.dispose();
    amountController.dispose();

    if (saved != true || title.isEmpty || amount <= 0) return;

    BudgetProvider.instance.addExpense(
      ExpenseModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        category: selectedCategory,
        amount: amount,
        date: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Budget & Expenses'),
        actions: [
          IconButton(
            tooltip: 'Set Budget',
            onPressed: () => _showSetBudgetDialog(context),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddExpenseDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Expense'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: BudgetProvider.instance,
          builder: (context, _) {
            final provider = BudgetProvider.instance;
            final ratio = provider.totalBudget <= 0
                ? 0.0
                : (provider.spentAmount / provider.totalBudget).clamp(0.0, 1.0);
            final isOverBudget = provider.remainingBalance < 0;

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              children: [
                // Budget summary banner
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.maroonLight,
                        AppColors.maroon,
                        AppColors.maroonDark,
                      ],
                    ),
                    border: Border.all(color: AppColors.gold, width: 1.4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Event Budget',
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.goldSoft,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => _showSetBudgetDialog(context),
                            icon: const Icon(
                              Icons.edit_outlined,
                              size: 16,
                              color: AppColors.goldBright,
                            ),
                            label: const Text(
                              'Edit',
                              style: TextStyle(color: AppColors.goldBright),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '₹${provider.totalBudget.toStringAsFixed(0)}',
                        style: textTheme.displaySmall?.copyWith(
                          color: AppColors.goldSoft,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 8,
                          backgroundColor:
                              AppColors.maroonDark.withValues(alpha: 0.6),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isOverBudget
                                ? AppColors.errorDark
                                : AppColors.goldBright,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Spent',
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.creamBorder,
                                ),
                              ),
                              Text(
                                '₹${provider.spentAmount.toStringAsFixed(0)}',
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.cream,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Remaining',
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.creamBorder,
                                ),
                              ),
                              Text(
                                '${isOverBudget ? '-₹' : '₹'}${provider.remainingBalance.abs().toStringAsFixed(0)}',
                                style: textTheme.titleMedium?.copyWith(
                                  color: isOverBudget
                                      ? AppColors.errorDark
                                      : AppColors.goldBright,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  'Expenses',
                  style: textTheme.titleLarge?.copyWith(color: AppColors.maroon),
                ),
                const SizedBox(height: 8),
                if (provider.expenses.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'No expenses added yet.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  ...provider.expenses.map(
                    (expense) => Card(
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: AppColors.goldSoft,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.receipt_long_rounded,
                            color: AppColors.maroon,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          expense.title,
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.maroon,
                          ),
                        ),
                        subtitle: Text(
                          '${expense.category}  •  ${_formatDate(expense.date)}',
                          style: textTheme.bodySmall,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '₹${expense.amount.toStringAsFixed(0)}',
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.maroonDark,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Delete expense',
                              iconSize: 18,
                              onPressed: () =>
                                  BudgetProvider.instance.deleteExpense(
                                expense.id,
                              ),
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: AppColors.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

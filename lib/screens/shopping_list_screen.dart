import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Shopping list screen with item quantity, estimated price (₹),
/// pending/purchased status tabs, and add/edit/delete support.
class ShoppingListScreen extends StatelessWidget {
  const ShoppingListScreen({super.key});

  Future<void> _showItemDialog(
    BuildContext context, {
    ShoppingItemModel? existing,
  }) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final qtyController = TextEditingController(text: existing?.quantity ?? '');
    final priceController = TextEditingController(
      text: existing != null ? existing.estimatedPrice.toStringAsFixed(0) : '',
    );

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existing == null ? 'Add Shopping Item' : 'Edit Item'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Item Name',
                hintText: 'e.g., Banana Leaves',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: qtyController,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                hintText: 'e.g., 2 kg, 10 pcs',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Estimated Price (₹)',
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
            child: Text(existing == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );

    final name = nameController.text.trim();
    final qty = qtyController.text.trim().isEmpty
        ? '1'
        : qtyController.text.trim();
    final price = double.tryParse(priceController.text.trim()) ?? 0;

    nameController.dispose();
    qtyController.dispose();
    priceController.dispose();

    if (saved != true || name.isEmpty) return;

    if (existing == null) {
      ShoppingProvider.instance.addItem(
        ShoppingItemModel(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name,
          quantity: qty,
          estimatedPrice: price,
        ),
      );
    } else {
      ShoppingProvider.instance.updateItem(
        existing.copyWith(name: name, quantity: qty, estimatedPrice: price),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          title: const Text('Shopping List'),
          bottom: const TabBar(
            labelColor: AppColors.goldSoft,
            unselectedLabelColor: AppColors.creamBorder,
            indicatorColor: AppColors.goldBright,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Pending'),
              Tab(text: 'Purchased'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showItemDialog(context),
          icon: const Icon(Icons.add_shopping_cart_rounded),
          label: const Text('Add Item'),
        ),
        body: SafeArea(
          child: ListenableBuilder(
            listenable: ShoppingProvider.instance,
            builder: (context, _) {
              final provider = ShoppingProvider.instance;
              final pending =
                  provider.items.where((i) => !i.isPurchased).toList();
              final purchased =
                  provider.items.where((i) => i.isPurchased).toList();

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Estimated Total',
                                  style: textTheme.labelSmall,
                                ),
                                Text(
                                  '₹${provider.totalEstimated.toStringAsFixed(0)}',
                                  style: textTheme.titleLarge?.copyWith(
                                    color: AppColors.maroon,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Purchased', style: textTheme.labelSmall),
                                Text(
                                  '₹${provider.purchasedTotal.toStringAsFixed(0)}',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppColors.success,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildList(context, pending, 'All items purchased!'),
                        _buildList(
                          context,
                          purchased,
                          'No purchased items yet.',
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    List<ShoppingItemModel> items,
    String emptyMessage,
  ) {
    final textTheme = Theme.of(context).textTheme;

    if (items.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: textTheme.titleMedium?.copyWith(color: AppColors.maroon),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            leading: Checkbox(
              value: item.isPurchased,
              activeColor: AppColors.maroon,
              onChanged: (_) =>
                  ShoppingProvider.instance.togglePurchased(item.id),
            ),
            title: Text(
              item.name,
              style: textTheme.bodyLarge?.copyWith(
                decoration:
                    item.isPurchased ? TextDecoration.lineThrough : null,
                color: item.isPurchased
                    ? AppColors.textSecondaryLight
                    : AppColors.textPrimaryLight,
              ),
            ),
            subtitle: Text(
              'Qty: ${item.quantity}  •  ₹${item.estimatedPrice.toStringAsFixed(0)}',
              style: textTheme.bodySmall,
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Edit item',
                  iconSize: 18,
                  onPressed: () => _showItemDialog(context, existing: item),
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: AppColors.goldDark,
                  ),
                ),
                IconButton(
                  tooltip: 'Delete item',
                  iconSize: 18,
                  onPressed: () =>
                      ShoppingProvider.instance.deleteItem(item.id),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

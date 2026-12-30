import 'package:flutter/foundation.dart';

import '../models/models.dart';

/// In-memory state provider for the festival & function shopping list.
class ShoppingProvider extends ChangeNotifier {
  ShoppingProvider._();

  static final ShoppingProvider instance = ShoppingProvider._();

  final List<ShoppingItemModel> _items = [
    const ShoppingItemModel(
      id: 'shop-1',
      name: 'Fresh Jasmine & Marigold Garlands',
      quantity: '4 strings',
      estimatedPrice: 600,
    ),
    const ShoppingItemModel(
      id: 'shop-2',
      name: 'Organic Jaggery & Raw Rice',
      quantity: '5 kg',
      estimatedPrice: 850,
    ),
    const ShoppingItemModel(
      id: 'shop-3',
      name: 'Clay Diyas & Cotton Wicks',
      quantity: '24 pcs',
      estimatedPrice: 300,
      isPurchased: true,
    ),
  ];

  List<ShoppingItemModel> get items => List.unmodifiable(_items);

  double get totalEstimated =>
      _items.fold(0, (sum, item) => sum + item.estimatedPrice);

  double get purchasedTotal => _items
      .where((item) => item.isPurchased)
      .fold(0, (sum, item) => sum + item.estimatedPrice);

  void addItem(ShoppingItemModel item) {
    _items.insert(0, item);
    notifyListeners();
  }

  void updateItem(ShoppingItemModel updated) {
    final index = _items.indexWhere((i) => i.id == updated.id);
    if (index == -1) return;
    _items[index] = updated;
    notifyListeners();
  }

  void togglePurchased(String id) {
    final index = _items.indexWhere((i) => i.id == id);
    if (index == -1) return;
    final item = _items[index];
    _items[index] = item.copyWith(isPurchased: !item.isPurchased);
    notifyListeners();
  }

  void deleteItem(String id) {
    _items.removeWhere((i) => i.id == id);
    notifyListeners();
  }
}

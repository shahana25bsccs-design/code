/// Represents a shopping item for a festival or family celebration.
class ShoppingItemModel {
  const ShoppingItemModel({
    required this.id,
    required this.name,
    required this.quantity,
    required this.estimatedPrice,
    this.isPurchased = false,
  });

  final String id;
  final String name;
  final String quantity;
  final double estimatedPrice;
  final bool isPurchased;

  ShoppingItemModel copyWith({
    String? name,
    String? quantity,
    double? estimatedPrice,
    bool? isPurchased,
  }) {
    return ShoppingItemModel(
      id: id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      estimatedPrice: estimatedPrice ?? this.estimatedPrice,
      isPurchased: isPurchased ?? this.isPurchased,
    );
  }
}

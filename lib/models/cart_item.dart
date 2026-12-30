import '../core/constants/app_constants.dart';
import 'beverage.dart';

class CartItem {
  final Beverage beverage;
  int quantity;

  CartItem({required this.beverage, this.quantity = 1});

  int get subtotal => beverage.price * quantity;

  String get formattedSubtotal => AppConstants.formatCurrency(subtotal);

  Map<String, dynamic> toMap() {
    return {
      'beverageId': beverage.id,
      'name': beverage.name,
      'unitPrice': beverage.price,
      'quantity': quantity,
      'subtotal': subtotal,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map, Beverage beverage) {
    return CartItem(
      beverage: beverage,
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
    );
  }
}

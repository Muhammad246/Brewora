import '../core/constants/app_constants.dart';
import 'cart_item.dart';

class OrderModel {
  final String orderId;
  final String userId;
  final String customerName;
  final String customerEmail;
  final List<CartItem> items;
  final int total;
  final dynamic createdAt;

  const OrderModel({
    required this.orderId,
    required this.userId,
    required this.customerName,
    required this.customerEmail,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  String get formattedTotal => AppConstants.formatCurrency(total);

  Map<String, dynamic> toMap({required Object serverTimestamp}) {
    final itemsMap = <String, dynamic>{};
    for (final item in items) {
      itemsMap[item.beverage.id] = item.toMap();
    }

    return {
      'userId': userId,
      'customerName': customerName,
      'customerEmail': customerEmail,
      'items': itemsMap,
      'total': total,
      'createdAt': serverTimestamp,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map, String id) {
    return OrderModel(
      orderId: id,
      userId: map['userId'] ?? '',
      customerName: map['customerName'] ?? 'Customer',
      customerEmail: map['customerEmail'] ?? '',
      items: const <CartItem>[],
      total: (map['total'] as num?)?.toInt() ?? 0,
      createdAt: map['createdAt'],
    );
  }
}

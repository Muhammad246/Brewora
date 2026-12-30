import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';

class OrderService {
  final DatabaseReference _dbRef;

  OrderService({DatabaseReference? dbRef})
    : _dbRef = dbRef ?? FirebaseDatabase.instance.ref();

  Future<String> placeOrder({
    required String userId,
    required String customerName,
    required String customerEmail,
    required List<CartItem> items,
    required int total,
  }) async {
    try {
      final ordersRef = _dbRef.child('orders');
      final newOrderRef = ordersRef.push();
      final orderId = newOrderRef.key;

      if (orderId == null) {
        throw Exception('Failed to generate order ID.');
      }

      final itemsMap = <String, dynamic>{};
      for (final item in items) {
        itemsMap[item.beverage.id] = item.toMap();
      }

      final orderData = {
        'userId': userId,
        'customerName': customerName,
        'customerEmail': customerEmail,
        'items': itemsMap,
        'total': total,
        'createdAt': ServerValue.timestamp,
      };

      await newOrderRef.set(orderData);
      debugPrint('Order successfully placed with ID: $orderId');
      return orderId;
    } catch (e) {
      debugPrint('Order placement error: $e');
      throw Exception('Failed to place order: $e');
    }
  }
}

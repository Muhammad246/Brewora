import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/beverage.dart';

class AdminService {
  final DatabaseReference _dbRef;

  AdminService({DatabaseReference? dbRef})
    : _dbRef = dbRef ?? FirebaseDatabase.instance.ref();

  Future<bool> checkIsAdmin(String uid) async {
    try {
      final snapshot = await _dbRef.child('admins/$uid').get();
      return snapshot.exists && snapshot.value == true;
    } catch (e) {
      debugPrint('Admin check error: $e');
      return false;
    }
  }

  Stream<List<OrderModel>> getOrdersStream() {
    return _dbRef.child('orders').onValue.map((event) {
      final snapshot = event.snapshot;
      if (!snapshot.exists || snapshot.value == null) {
        return <OrderModel>[];
      }

      final data = snapshot.value;
      final orders = <OrderModel>[];

      if (data is Map) {
        data.forEach((key, value) {
          if (value is Map) {
            final mapVal = Map<String, dynamic>.from(value);
            final rawItems = mapVal['items'] as Map<dynamic, dynamic>? ?? {};
            final cartItems = <CartItem>[];

            rawItems.forEach((bevId, itemVal) {
              if (itemVal is Map) {
                final itemMap = Map<String, dynamic>.from(itemVal);
                final beverage = Beverage(
                  id: bevId.toString(),
                  name: itemMap['name'] ?? '',
                  category: '',
                  description: '',
                  price: (itemMap['unitPrice'] as num?)?.toInt() ?? 0,
                );
                cartItems.add(
                  CartItem(
                    beverage: beverage,
                    quantity: (itemMap['quantity'] as num?)?.toInt() ?? 1,
                  ),
                );
              }
            });

            orders.add(
              OrderModel(
                orderId: key.toString(),
                userId: mapVal['userId'] ?? '',
                customerName: mapVal['customerName'] ?? 'Customer',
                customerEmail: mapVal['customerEmail'] ?? '',
                items: cartItems,
                total: (mapVal['total'] as num?)?.toInt() ?? 0,
                createdAt: mapVal['createdAt'],
              ),
            );
          }
        });
      }

      // Sort orders newest first (descending timestamp)
      orders.sort((a, b) {
        final timeA = a.createdAt is int ? a.createdAt as int : 0;
        final timeB = b.createdAt is int ? b.createdAt as int : 0;
        return timeB.compareTo(timeA);
      });

      return orders;
    });
  }
}

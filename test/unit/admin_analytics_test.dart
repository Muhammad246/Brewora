import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/core/constants/app_constants.dart';
import 'package:mad_assignment_01_coffee/models/order.dart';

void main() {
  group('Admin Analytics & Currency Formatting Tests', () {
    test('Currency formatting with thousands separators', () {
      expect(AppConstants.formatCurrency(320), 'Rs. 320');
      expect(AppConstants.formatCurrency(1000), 'Rs. 1,000');
      expect(AppConstants.formatCurrency(2220), 'Rs. 2,220');
      expect(AppConstants.formatCurrency(1540000), 'Rs. 1,540,000');
    });

    test(
      'Order analytics calculation for empty, single, and multiple orders',
      () {
        // 1. Empty order collection
        List<OrderModel> orders = [];
        int totalOrders = orders.length;
        int totalRevenue = orders.fold(0, (sum, o) => sum + o.total);

        expect(totalOrders, 0);
        expect(totalRevenue, 0);

        // 2. Single order
        orders = [
          OrderModel(
            orderId: 'ord_1',
            userId: 'user_1',
            customerName: 'Ali',
            customerEmail: 'ali@test.com',
            items: const [],
            total: 1000,
            createdAt: 1700000000000,
          ),
        ];
        totalOrders = orders.length;
        totalRevenue = orders.fold(0, (sum, o) => sum + o.total);

        expect(totalOrders, 1);
        expect(totalRevenue, 1000);
        expect(AppConstants.formatCurrency(totalRevenue), 'Rs. 1,000');

        // 3. Multiple orders (matching user observation: 1000, 670, 550 -> total 2220)
        orders = [
          OrderModel(
            orderId: 'ord_1',
            userId: 'user_1',
            customerName: 'Ali',
            customerEmail: 'ali@test.com',
            items: const [],
            total: 1000,
            createdAt: 1700000000000,
          ),
          OrderModel(
            orderId: 'ord_2',
            userId: 'user_2',
            customerName: 'Sara',
            customerEmail: 'sara@test.com',
            items: const [],
            total: 670,
            createdAt: 1700000001000,
          ),
          OrderModel(
            orderId: 'ord_3',
            userId: 'user_3',
            customerName: 'Bilal',
            customerEmail: 'bilal@test.com',
            items: const [],
            total: 550,
            createdAt: 1700000002000,
          ),
        ];
        totalOrders = orders.length;
        totalRevenue = orders.fold(0, (sum, o) => sum + o.total);

        expect(totalOrders, 3);
        expect(totalRevenue, 2220);
        expect(AppConstants.formatCurrency(totalRevenue), 'Rs. 2,220');
      },
    );
  });
}

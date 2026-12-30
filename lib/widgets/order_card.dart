import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../models/order.dart';

/// Card widget displaying customer order details in the admin dashboard.
class OrderCard extends StatelessWidget {
  final OrderModel order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    String dateStr = 'Recent Order';
    if (order.createdAt is int) {
      final dateTime = DateTime.fromMillisecondsSinceEpoch(
        order.createdAt as int,
      );
      dateStr =
          '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')} '
          '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Order ID & Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Order #${order.orderId.substring(order.orderId.length > 8 ? order.orderId.length - 8 : 0)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppConstants.espresso,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: AppConstants.caramel,
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: Text(
                    order.formattedTotal,
                    style: const TextStyle(
                      color: AppConstants.espresso,
                      fontWeight: FontWeight.bold,
                      fontSize: 13.0,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 16),

            // Customer Info
            Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 16,
                  color: AppConstants.mocha,
                ),
                const SizedBox(width: 6),
                Text(
                  order.customerName,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textPrimary,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.email_outlined,
                  size: 16,
                  color: AppConstants.mocha,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    order.customerEmail,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppConstants.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 16,
                  color: AppConstants.mocha,
                ),
                const SizedBox(width: 6),
                Text(
                  dateStr,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppConstants.textSecondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Ordered Items Summary
            Text(
              'Ordered Items (${order.items.length}):',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppConstants.mocha,
              ),
            ),
            const SizedBox(height: 4),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 2.0, left: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '• ${item.beverage.name} (x${item.quantity})',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppConstants.textPrimary,
                      ),
                    ),
                    Text(
                      'Rs. ${item.subtotal}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppConstants.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

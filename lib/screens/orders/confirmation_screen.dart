import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../models/cart_item.dart';
import '../../widgets/custom_button.dart';

class ConfirmationScreen extends StatelessWidget {
  final String orderId;
  final String customerName;
  final List<CartItem> items;
  final int total;

  const ConfirmationScreen({
    super.key,
    required this.orderId,
    required this.customerName,
    required this.items,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shortOrderId = orderId.length > 8
        ? orderId.substring(orderId.length - 8)
        : orderId;

    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Order Confirmation'),
          automaticallyImplyLeading: false,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),
                const Center(
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: AppConstants.sageGreen,
                    child: Icon(
                      Icons.check_rounded,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Order Placed Successfully!',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppConstants.espresso,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Thank you, $customerName. Your brew is being prepared.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppConstants.textSecondary,
                  ),
                ),

                const SizedBox(height: AppConstants.paddingLarge),

                // Order Details Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.paddingLarge),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Order Number:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppConstants.mocha,
                              ),
                            ),
                            Text(
                              '#$shortOrderId',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppConstants.espresso,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        const Text(
                          'Order Summary',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppConstants.espresso,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${item.beverage.name} (x${item.quantity})',
                                  style: const TextStyle(
                                    color: AppConstants.textPrimary,
                                  ),
                                ),
                                Text(
                                  item.formattedSubtotal,
                                  style: const TextStyle(
                                    color: AppConstants.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Order Total (PKR):',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppConstants.espresso,
                              ),
                            ),
                            Text(
                              AppConstants.formatCurrency(total),
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 18,
                                color: AppConstants.espresso,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.paddingLarge * 1.5),

                CustomButton(
                  text: 'Back to Menu',
                  onPressed: () => Navigator.pop(context),
                  icon: Icons.local_cafe_rounded,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

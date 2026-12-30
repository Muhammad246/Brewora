import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../models/cart_item.dart';
import '../../services/notification_service.dart';
import '../../services/order_service.dart';
import '../../widgets/cart_item_card.dart';
import '../../widgets/custom_button.dart';
import '../orders/confirmation_screen.dart';

class CartScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  final String userId;
  final String userName;
  final String userEmail;
  final VoidCallback onCartUpdated;
  final VoidCallback onCartCleared;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.onCartUpdated,
    required this.onCartCleared,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final OrderService _orderService = OrderService();
  bool _isPlacingOrder = false;

  int get _cartTotal {
    return widget.cartItems.fold(0, (sum, item) => sum + item.subtotal);
  }

  void _increment(CartItem item) {
    setState(() {
      item.quantity++;
    });
    widget.onCartUpdated();
  }

  void _decrement(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        widget.cartItems.remove(item);
      }
    });
    widget.onCartUpdated();
  }

  void _removeItem(CartItem item) {
    setState(() {
      widget.cartItems.remove(item);
    });
    widget.onCartUpdated();
  }

  Future<void> _handlePlaceOrder() async {
    if (widget.cartItems.isEmpty) return;

    setState(() {
      _isPlacingOrder = true;
    });

    try {
      final placedItems = List<CartItem>.from(widget.cartItems);
      final placedTotal = _cartTotal;

      final orderId = await _orderService.placeOrder(
        userId: widget.userId,
        customerName: widget.userName,
        customerEmail: widget.userEmail,
        items: placedItems,
        total: placedTotal,
      );

      // Trigger local order confirmation notification
      await NotificationService().showOrderConfirmationNotification(
        orderId: orderId,
        total: placedTotal,
      );

      widget.onCartCleared();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ConfirmationScreen(
            orderId: orderId,
            customerName: widget.userName,
            items: placedItems,
            total: placedTotal,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to place order: $e'),
          backgroundColor: AppConstants.errorRed,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPlacingOrder = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: widget.cartItems.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.shopping_cart_outlined,
                      size: 80,
                      color: AppConstants.caramel,
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),
                    Text(
                      'Your cart is empty',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppConstants.espresso,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    const Text(
                      'Explore our menu and add your favorite specialty coffee or beverage.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppConstants.textSecondary),
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),
                    CustomButton(
                      text: 'Continue Shopping',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = widget.cartItems[index];
                      return CartItemCard(
                        cartItem: item,
                        onIncrement: () => _increment(item),
                        onDecrement: () => _decrement(item),
                        onRemove: () => _removeItem(item),
                      );
                    },
                  ),
                ),

                // Order Checkout Summary Bottom Bar
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Amount:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppConstants.textSecondary,
                              ),
                            ),
                            Text(
                              AppConstants.formatCurrency(_cartTotal),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppConstants.espresso,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.paddingMedium),
                        CustomButton(
                          text: 'Place Order',
                          onPressed: _handlePlaceOrder,
                          isLoading: _isPlacingOrder,
                          icon: Icons.check_circle_outline_rounded,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

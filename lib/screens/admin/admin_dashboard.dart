import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../models/order.dart';
import '../../services/admin_service.dart';
import '../../widgets/order_card.dart';

class AdminDashboard extends StatefulWidget {
  final String currentUserId;

  const AdminDashboard({super.key, required this.currentUserId});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final AdminService _adminService = AdminService();

  bool _isCheckingAdmin = true;
  bool _isAdmin = false;

  @override
  void initState() {
    super.initState();
    _verifyAdmin();
  }

  Future<void> _verifyAdmin() async {
    final isAdmin = await _adminService.checkIsAdmin(widget.currentUserId);
    if (mounted) {
      setState(() {
        _isAdmin = isAdmin;
        _isCheckingAdmin = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isCheckingAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Dashboard')),
        body: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppConstants.caramel),
          ),
        ),
      );
    }

    if (!_isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Dashboard')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.admin_panel_settings_outlined,
                  size: 80,
                  color: AppConstants.errorRed,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Access Denied',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppConstants.espresso,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                const Text(
                  'You do not have administrative privileges to view the Brewora Admin Dashboard.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppConstants.textSecondary),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: SafeArea(
        child: StreamBuilder<List<OrderModel>>(
          stream: _adminService.getOrdersStream(),
          builder: (context, orderSnapshot) {
            if (orderSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppConstants.caramel,
                  ),
                ),
              );
            }

            final orders = orderSnapshot.data ?? [];
            final totalOrders = orders.length;
            final totalRevenue = orders.fold(
              0,
              (sum, order) => sum + order.total,
            );
            const totalBeverages = 16; // Standard Brewora menu catalog size

            return CustomScrollView(
              slivers: [
                // Statistics Header Section
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Business Analytics',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.espresso,
                          ),
                        ),
                        const SizedBox(height: AppConstants.paddingSmall),
                        Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                title: 'Beverages',
                                value: '$totalBeverages',
                                icon: Icons.coffee_rounded,
                                color: AppConstants.mocha,
                              ),
                            ),
                            const SizedBox(width: AppConstants.paddingSmall),
                            Expanded(
                              child: _StatCard(
                                title: 'Orders',
                                value: '$totalOrders',
                                icon: Icons.receipt_long_rounded,
                                color: AppConstants.caramel,
                              ),
                            ),
                            const SizedBox(width: AppConstants.paddingSmall),
                            Expanded(
                              child: _StatCard(
                                title: 'Revenue',
                                value: AppConstants.formatCurrency(
                                  totalRevenue,
                                ),
                                icon: Icons.payments_rounded,
                                color: AppConstants.sageGreen,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.paddingLarge),
                        Text(
                          'Live Customer Orders (Newest First)',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.espresso,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                if (orders.isEmpty)
                  const SliverFillRemaining(
                    child: Center(
                      child: Text(
                        'No customer orders received yet.',
                        style: TextStyle(color: AppConstants.textSecondary),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingMedium,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return OrderCard(order: orders[index]);
                      }, childCount: orders.length),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppConstants.espresso,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: AppConstants.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

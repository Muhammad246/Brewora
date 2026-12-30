import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/menu_data.dart';
import '../../models/beverage.dart';
import '../../models/cart_item.dart';
import '../../services/admin_service.dart';
import '../../services/auth_service.dart';
import '../../services/menu_service.dart';
import '../../widgets/beverage_card.dart';
import '../../widgets/category_chip.dart';
import '../admin/admin_dashboard.dart';
import '../auth/login_screen.dart';
import '../cart/cart_screen.dart';

/// Menu Screen for displaying Brewora beverages with live Firebase Realtime Database sync and shopping cart.
class MenuScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final AuthService? authService;

  const MenuScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    this.authService,
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  late final AuthService _authService;
  final MenuService _menuService = MenuService();
  final AdminService _adminService = AdminService();

  String _selectedCategory = 'All';
  final List<CartItem> _cartItems = [];
  bool _isAdmin = false;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
    _checkAdminStatus();
  }

  Future<void> _checkAdminStatus() async {
    final user = _authService.currentUser;
    if (user != null) {
      final isAdmin = await _adminService.checkIsAdmin(user.uid);
      if (mounted) {
        setState(() {
          _isAdmin = isAdmin;
        });
      }
    }
  }

  void _addToCart(Beverage beverage) {
    if (!beverage.available) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${beverage.name} is currently unavailable.'),
          backgroundColor: AppConstants.errorRed,
        ),
      );
      return;
    }

    setState(() {
      final existingIndex = _cartItems.indexWhere(
        (item) => item.beverage.id == beverage.id,
      );

      if (existingIndex >= 0) {
        _cartItems[existingIndex].quantity++;
      } else {
        _cartItems.add(CartItem(beverage: beverage, quantity: 1));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${beverage.name} to cart'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  int get _cartItemCount {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  Future<void> _handleLogout() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to log out of Brewora?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorRed,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _authService.signOut();
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout failed: $e'),
          backgroundColor: AppConstants.errorRed,
        ),
      );
    }
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentUserId = _authService.currentUser?.uid ?? 'anonymous_user';

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_cafe_rounded, color: AppConstants.cream, size: 22),
            SizedBox(width: 8),
            Text(AppConstants.appName),
          ],
        ),
        actions: [
          // Admin Dashboard Action (if admin)
          if (_isAdmin)
            IconButton(
              icon: const Icon(
                Icons.admin_panel_settings_rounded,
                color: AppConstants.cream,
              ),
              tooltip: 'Admin Dashboard',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AdminDashboard(currentUserId: currentUserId),
                  ),
                );
              },
            ),

          // Shopping Cart Action with Badge
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: AppConstants.cream,
                ),
                tooltip: 'Shopping Cart',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartScreen(
                        cartItems: _cartItems,
                        userId: currentUserId,
                        userName: widget.userName,
                        userEmail: widget.userEmail,
                        onCartUpdated: () => setState(() {}),
                        onCartCleared: () => setState(() => _cartItems.clear()),
                      ),
                    ),
                  );
                },
              ),
              if (_cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppConstants.caramel,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '$_cartItemCount',
                      style: const TextStyle(
                        color: AppConstants.espresso,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),

          // Logout Action
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: AppConstants.cream),
            tooltip: 'Logout',
            onPressed: _handleLogout,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Greeting Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: AppConstants.espresso,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(AppConstants.borderRadiusLarge),
                  bottomRight: Radius.circular(AppConstants.borderRadiusLarge),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppConstants.caramel,
                        child: Icon(
                          Icons.person_rounded,
                          color: AppConstants.espresso,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back, ${widget.userName}!',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: AppConstants.cream,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              widget.userEmail,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppConstants.cream.withValues(
                                  alpha: 0.8,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Text(
                    'What brew are you craving today?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppConstants.caramel,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            // Horizontal Category Filter Bar
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
              ),
              child: Text(
                'Categories',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppConstants.espresso,
                ),
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMedium,
                ),
                itemCount: MenuData.categories.length,
                itemBuilder: (context, index) {
                  final category = MenuData.categories[index];
                  return CategoryChip(
                    label: category,
                    isSelected: _selectedCategory == category,
                    onTap: () => _onCategorySelected(category),
                  );
                },
              ),
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            // Live Menu Stream from Firebase Realtime Database
            Expanded(
              child: StreamBuilder<List<Beverage>>(
                stream: _menuService.getBeveragesStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppConstants.caramel,
                        ),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(
                          AppConstants.paddingLarge,
                        ),
                        child: Text(
                          'Error loading menu: ${snapshot.error}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppConstants.errorRed),
                        ),
                      ),
                    );
                  }

                  final allBeverages = snapshot.data ?? [];
                  final filteredBeverages = _selectedCategory == 'All'
                      ? allBeverages
                      : allBeverages
                            .where((b) => b.category == _selectedCategory)
                            .toList();

                  if (filteredBeverages.isEmpty) {
                    return const Center(
                      child: Text('No beverages found in this category.'),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.paddingMedium,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Live Menu Catalog',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppConstants.espresso,
                              ),
                            ),
                            Text(
                              '${filteredBeverages.length} item${filteredBeverages.length == 1 ? "" : "s"}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppConstants.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.paddingMedium,
                          ),
                          itemCount: filteredBeverages.length,
                          itemBuilder: (context, index) {
                            final beverage = filteredBeverages[index];
                            return BeverageCard(
                              beverage: beverage,
                              onAddToCart: () => _addToCart(beverage),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

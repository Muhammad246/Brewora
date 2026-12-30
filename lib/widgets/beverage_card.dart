import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../models/beverage.dart';
import 'beverage_image.dart';

/// Reusable card displaying a beverage's image, details, price, and Add to Cart action.
class BeverageCard extends StatelessWidget {
  final Beverage beverage;
  final VoidCallback? onAddToCart;
  final VoidCallback? onTap;

  const BeverageCard({
    super.key,
    required this.beverage,
    this.onAddToCart,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Beverage Photography Component
              BeverageImage(
                imageUrl: beverage.imageUrl,
                beverageName: beverage.name,
                photographerName: beverage.photographerName,
                photographerProfileUrl: beverage.photographerProfileUrl,
                width: 100,
                height: 100,
                showAttribution: true,
              ),

              const SizedBox(width: AppConstants.paddingMedium),

              // Beverage Details & Pricing
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Tag
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 3.0,
                      ),
                      decoration: BoxDecoration(
                        color: AppConstants.cream,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      child: Text(
                        beverage.category.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10.0,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.mocha,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Beverage Name
                    Text(
                      beverage.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppConstants.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Short Description
                    Text(
                      beverage.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppConstants.textSecondary,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Price & Add to Cart Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          beverage.formattedPrice,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppConstants.espresso,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: beverage.available ? onAddToCart : null,
                          icon: const Icon(
                            Icons.add_shopping_cart_rounded,
                            size: 16,
                          ),
                          label: Text(beverage.available ? 'Add' : 'Sold Out'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: beverage.available
                                ? AppConstants.espresso
                                : Colors.grey,
                            foregroundColor: AppConstants.cream,
                            minimumSize: const Size(80, 36),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            textStyle: const TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

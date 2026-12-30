import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';

/// Reusable horizontal filter chip for beverage category selection.
class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppConstants.paddingSmall),
      child: ChoiceChip(
        label: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppConstants.cream : AppConstants.espresso,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14.0,
          ),
        ),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: AppConstants.espresso,
        backgroundColor: AppConstants.cream,
        elevation: isSelected ? 2 : 0,
        side: BorderSide(
          color: isSelected
              ? AppConstants.espresso
              : AppConstants.caramel.withValues(alpha: 0.4),
          width: 1.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        ),
      ),
    );
  }
}

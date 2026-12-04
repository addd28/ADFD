import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Category button tile used in the Hotels / Flights / All quick-filter bar.
class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.iconWidget,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final Color backgroundColor;
  final Widget iconWidget;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 76,
              width: double.infinity,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(14),
                border: isSelected
                    ? Border.all(color: AppColors.primaryAccent, width: 1.5)
                    : Border.all(color: Colors.transparent, width: 1.5),
              ),
              alignment: Alignment.center,
              child: iconWidget,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? AppColors.primaryAccent
                    : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

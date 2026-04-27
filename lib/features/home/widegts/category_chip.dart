import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.lable,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    });
  final String lable;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? AppColors.primary : Colors.grey[100],
              boxShadow: isSelected ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  offset: Offset(3, 3),
                  blurRadius: 6,
                  spreadRadius: 8,
                ),
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.6),
                  offset: Offset(-2, -2),
                  blurRadius: 6,
                  spreadRadius: 8,
                )
              ] :
              [
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.9),
                  offset: Offset(-6, -6),
                  blurRadius: 12,
                  spreadRadius: 8,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  offset: Offset(-6, -6),
                  blurRadius: 12,
                  spreadRadius: 8,
                )
              ],
            ),
            child: Center(
              child: FaIcon(icon, size: 28, color: isSelected ? Colors.white : AppColors.primary),
            ),
          ),
          const SizedBox(height: 8),
          Text(lable, style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
            color: isSelected ? AppColors.primary : AppColors.textsecondary,
            letterSpacing: 0.2
          ),)
        ],
      ),
    );
  }
}


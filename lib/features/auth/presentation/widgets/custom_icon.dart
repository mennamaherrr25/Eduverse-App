import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({super.key, required this.icon});
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            spreadRadius: 3,
            blurRadius: .2,
            blurStyle: BlurStyle.outer,
            color: AppColors.primaryColor.withValues(alpha: 2),
          ),
        ],
      ),
      child: Image.asset(icon, width: 40, height: 40),
    );
  }
}

import 'package:e_learning_app/core/constants/app_colors.dart';

import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.style,
    required this.onPressed,
  });
  final String text;
  final TextStyle? style;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          disabledBackgroundColor: Colors.grey, // 👈
          disabledForegroundColor: Colors.white60, //
        ),
        onPressed: onPressed,
        child: Text(text, style: style),
      ),
    );
  }
}

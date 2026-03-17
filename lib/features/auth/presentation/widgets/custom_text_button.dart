import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.onPressed,
    required this.text,
  });
  final void Function()? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: CustomTextWidget(
        text: text,
        style: AppTextStyles.s18w500().copyWith(
          color: AppColors.primaryColor,
          fontSize: 16,
        ),
      ),
    );
  }
}

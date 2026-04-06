import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class TopIntro extends StatelessWidget {
  const TopIntro({super.key, required this.name});
  final String name;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.25,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(50),
              bottomRight: Radius.circular(50),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: 16,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, $name',
                  style: AppTextStyles.s30Bold().copyWith(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                Text(
                  'Welcome to EduVerse',
                  style: AppTextStyles.s30Bold().copyWith(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 14),
                CustomTextFormField(
                  hintText: 'What are you looking for ?',
                  prefixIcon: Icon(Icons.search),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

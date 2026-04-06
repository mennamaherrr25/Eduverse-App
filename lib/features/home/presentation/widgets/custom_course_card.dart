import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:flutter/material.dart';

class CustomCourseCard extends StatelessWidget {
  const CustomCourseCard({super.key, required this.courseModel});
  final CourseModel courseModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: AppColors.primaryColor,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8, top: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                courseModel.image,
                width: 140,
                height: 130,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: CustomTextWidget(
                text: courseModel.title,
                style: AppTextStyles.s14w600().copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            CustomTextWidget(
              text: '${courseModel.price} EGP',
              style: AppTextStyles.s30Bold().copyWith(
                fontSize: 12,
                color: AppColors.lightGreyColor,
              ),
            ),
            SmallCustomButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.courseDetails,
                  arguments: courseModel,
                );
              },
              text: 'Show Details',
              style: AppTextStyles.s14w600().copyWith(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SmallCustomButton extends StatelessWidget {
  const SmallCustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.style,
  });

  final void Function()? onPressed;
  final String text;
  final TextStyle style;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
      onPressed: onPressed,
      child: CustomTextWidget(
        text: text,
        style: style,
        //   AppTextStyles.s14w600().copyWith(
        //    color: Colors.white,
        //  fontSize: 12,
        // ),
      ),
    );
  }
}

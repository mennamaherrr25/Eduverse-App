import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';

class CourseVideosView extends StatelessWidget {
  const CourseVideosView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryColor,
        title: CustomTextWidget(
          text: 'Course Videos',
          style: AppTextStyles.s20bold(),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 8),
        physics: BouncingScrollPhysics(),
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          return VideoCard();
        },
      ),
    );
  }
}

class VideoCard extends StatelessWidget {
  const VideoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, top: 4),
      child: Card(
        shadowColor: AppColors.primaryColor,
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 4, left: 6, right: 6),
          child: ListTile(
            onTap: () {},
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                fit: BoxFit.cover,
                width: 74,
                height: 84,

                'https://webandcrafts.com/_next/image?url=https%3A%2F%2Fadmin.wac.co%2Fuploads%2FFeatures_Of_Python_1_f4ccd6d9f7.jpg&w=4500&q=90',
              ),
            ),
            title: CustomTextWidget(
              text: 'OOP in Dart',
              style: AppTextStyles.s16boldrg(),
            ),
            subtitle: CustomTextWidget(
              text: 'Understanding classes and objects',
              style: AppTextStyles.s12rg(),
            ),
            trailing: Icon(
              Icons.play_circle_filled_rounded,
              size: 36,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}

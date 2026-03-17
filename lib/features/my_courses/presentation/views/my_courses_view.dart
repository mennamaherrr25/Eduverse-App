import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/home/presentation/widgets/custom_course_card.dart';
import 'package:flutter/material.dart';

class MyCoursesView extends StatelessWidget {
  const MyCoursesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        backgroundColor: AppColors.primaryColor,
        title: CustomTextWidget(
          text: 'Subscribed Courses',
          style: AppTextStyles.s20bold(),
        ),
      ),
      body: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: 5,
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        itemBuilder: (BuildContext context, int index) {
          return SizedBox(
            width: double.infinity,
            height: 150,
            child: Card(
              shadowColor: AppColors.primaryColor,

              //surfaceTintColor: Colors.deepOrange,
              elevation: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      fit: BoxFit.cover,
                      width: 160,
                      height: 120,

                      'https://webandcrafts.com/_next/image?url=https%3A%2F%2Fadmin.wac.co%2Fuploads%2FFeatures_Of_Python_1_f4ccd6d9f7.jpg&w=4500&q=90',
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomTextWidget(
                        text: 'Course Title',
                        style: AppTextStyles.s18bold().copyWith(fontSize: 17),
                      ),
                      SizedBox(height: 8),

                      SmallCustomButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.courseVideos);
                        },
                        text: 'compelete course',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

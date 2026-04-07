import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/course_videos/presentation/views/course_videos_view.dart';
//import 'package:e_learning_app/features/course_videos/data/models/video_model.dart';
import 'package:e_learning_app/features/home/presentation/widgets/custom_course_card.dart';
import 'package:e_learning_app/features/my_courses/data/repo/my_courses_repo.dart';
import 'package:e_learning_app/features/my_courses/presentation/cubit/my_courses_cubit.dart';
import 'package:e_learning_app/features/my_courses/presentation/cubit/my_courses_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCoursesView extends StatelessWidget {
  const MyCoursesView();
  //final VideoModel videoModel;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyCoursesCubit(MyCoursesRepo())..getCoursesList(),
      child: BlocConsumer<MyCoursesCubit, MyCoursesStates>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is FailureMyCoursesStates) {
            Center(
              child: Text(
                state.errMsg.toString(),
                style: AppTextStyles.s18bold(),
              ),
            );
          }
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
            body: state is LoadingMyCoursesStates
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : state is LoadedMyCoursesStates
                ? state.coursesList.isEmpty
                      ? Center(
                          child: Text(
                            'No Courses Enrolled',
                            style: AppTextStyles.s18bold(),
                          ),
                        )
                      : ListView.builder(
                          physics: BouncingScrollPhysics(),
                          itemCount: state.coursesList.length,
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          itemBuilder: (BuildContext context, int index) {
                            return SizedBox(
                              width: double.infinity,
                              height: 150,
                              child: Card(
                                shadowColor: AppColors.primaryColor,

                                //surfaceTintColor: Colors.deepOrange,
                                elevation: 2,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.network(
                                        fit: BoxFit.fitHeight,
                                        width: 160,
                                        height: 120,

                                        state.coursesList[index].image,
                                      ),
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomTextWidget(
                                          text: state.coursesList[index].title,
                                          style: AppTextStyles.s18bold()
                                              .copyWith(fontSize: 17),
                                        ),
                                        SizedBox(height: 8),

                                        SmallCustomButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    CourseVideosView(
                                                      courseId: state
                                                          .coursesList[index]
                                                          .id,
                                                      courseImage: state
                                                          .coursesList[index]
                                                          .image,
                                                    ),
                                              ),
                                            );
                                          },
                                          text: 'compelete course',
                                          style: AppTextStyles.s14w600()
                                              .copyWith(
                                                color: Colors.white,
                                                fontSize: 12,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        )
                : SizedBox(),
          );
        },
      ),
    );
  }
}

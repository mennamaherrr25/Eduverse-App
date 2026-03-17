import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:e_learning_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:e_learning_app/features/home/presentation/cubit/home_states.dart';
import 'package:e_learning_app/features/home/presentation/widgets/custom_course_card.dart';
import 'package:e_learning_app/features/home/presentation/widgets/top_intro.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(body: Column(children: [TopIntro(), HomeBody()])),
    );
  }
}

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12),
        child: BlocProvider(
          create: (context) => HomeCubit(HomeRepo())..getCourseData(),
          child: BlocConsumer<HomeCubit, HomeStates>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is FailureHomeState) {
                return Center(
                  child: CustomTextWidget(
                    text: state.errMsg,
                    style: AppTextStyles.s18w500().copyWith(
                      color: Colors.black,
                    ),
                  ),
                );
              }
              if (state is LoadingHomeState) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              }

              if (state is LoadedHomeState) {
                return state.courseList.isEmpty
                    ? CustomTextWidget(
                        text: 'No courses found',
                        style: AppTextStyles.s18w500().copyWith(
                          color: Colors.black,
                        ),
                      )
                    : GridView.builder(
                        physics: BouncingScrollPhysics(),
                        padding: EdgeInsets.only(top: 16, bottom: 16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 4,
                          crossAxisSpacing: 2,
                          childAspectRatio: 1 / 1.5,
                          // .6 / 1,
                          crossAxisCount: 2,
                        ),

                        itemCount: state.courseList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return CustomCourseCard(
                            courseModel: state.courseList[index],
                          );
                        },
                      );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}

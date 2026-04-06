import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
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
    return BlocProvider(
      create: (context) => HomeCubit(HomeRepo())..getCourseData(),
      child: Scaffold(
        // ✅ Scaffold هنا بره
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: BlocConsumer<HomeCubit, HomeStates>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is LoadingHomeState) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              }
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
              if (state is LoadedHomeState) {
                return Column(
                  children: [
                    TopIntro(
                      name: context.read<HomeCubit>().userName, // ✅
                      //بدل اما استخدم الكيوبيت والريبو اقدر اظهر الاسم بسطر واحد
                      //Supabase.instance.client.auth.currentUser?.userMetadata?['name'] ?? 'User',
                    ),
                    HomeBody(
                      courseList: state.courseList,
                    ), // ✅ بس بتبعت الـ list
                  ],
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

class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.courseList}); // ✅ بس الـ list
  final List<CourseModel> courseList;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12),
        child: courseList.isEmpty
            ? Center(
                child: CustomTextWidget(
                  text: 'No courses found',
                  style: AppTextStyles.s18w500().copyWith(color: Colors.black),
                ),
              )
            : GridView.builder(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.only(top: 16, bottom: 16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 2,
                  childAspectRatio: 1 / 1.5,
                  crossAxisCount: 2,
                ),
                itemCount: courseList.length,
                itemBuilder: (context, index) {
                  return CustomCourseCard(courseModel: courseList[index]);
                },
              ),
      ),
    );
  }
}

// import 'package:e_learning_app/core/constants/app_colors.dart';
// import 'package:e_learning_app/core/theme/app_text_styles.dart';
// import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
// import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
// import 'package:e_learning_app/features/home/presentation/cubit/home_cubit.dart';
// import 'package:e_learning_app/features/home/presentation/cubit/home_states.dart';
// import 'package:e_learning_app/features/home/presentation/widgets/custom_course_card.dart';
// import 'package:e_learning_app/features/home/presentation/widgets/top_intro.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class HomeView extends StatelessWidget {
//   const HomeView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: BlocProvider(
//         create: (context) => HomeCubit(HomeRepo())
//           ..getCourseData()
//           ..getUserName(),
//         child: BlocConsumer<HomeCubit, HomeStates>(
//           listener: (context, state) {},
//           builder: (context, state) {
//             if (state is FailureHomeState) {
//               return Center(
//                 child: CustomTextWidget(
//                   text: state.errMsg,
//                   style: AppTextStyles.s18w500().copyWith(color: Colors.black),
//                 ),
//               );
//             }
//             if (state is LoadingHomeState) {
//               return Center(
//                 child: CircularProgressIndicator(color: AppColors.primaryColor),
//               );
//             }

//             if (state is LoadedHomeState) {
//               return state.courseList.isEmpty
//                   ? CustomTextWidget(
//                       text: 'No courses found',
//                       style: AppTextStyles.s18w500().copyWith(
//                         color: Colors.black,
//                       ),
//                     )
//                   : Scaffold(
//                       body: Column(
//                         children: [
//                           TopIntro(name: context.read<HomeCubit>().userName),
//                           //بدل اما استخدم الكيوبيت والريبو اقدر اظهر الاسم بسطر واحد
//                           //Supabase.instance.client.auth.currentUser?.userMetadata?['name'] ?? 'User',
//                           HomeBody(state: state),
//                         ],
//                       ),
//                     );
//             }
//             return SizedBox();
//           },
//         ),
//       ),
//     );
//   }
// }

// class HomeBody extends StatelessWidget {
//   const HomeBody({super.key, required this.state});
//   final state;
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.only(left: 12, right: 12),
//         child: GridView.builder(
//           physics: BouncingScrollPhysics(),
//           padding: EdgeInsets.only(top: 16, bottom: 16),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             mainAxisSpacing: 4,
//             crossAxisSpacing: 2,
//             childAspectRatio: 1 / 1.5,
//             // .6 / 1,
//             crossAxisCount: 2,
//           ),

//           itemCount: state.courseList.length,
//           itemBuilder: (BuildContext context, int index) {
//             return CustomCourseCard(courseModel: state.courseList[index]);
//           },
//         ),
//       ),
//     );
//   }
// }

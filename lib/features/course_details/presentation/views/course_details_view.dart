import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/function.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_button.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/course_details/data/repo/course_details_repo.dart';
import 'package:e_learning_app/features/course_details/presentation/cubit/course_details_cubit.dart';
import 'package:e_learning_app/features/course_details/presentation/cubit/course_details_state.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseDetailsView extends StatefulWidget {
  const CourseDetailsView({super.key, required this.courseModel});
  final CourseModel courseModel;

  @override
  State<CourseDetailsView> createState() => _CourseDetailsViewState();
}

class _CourseDetailsViewState extends State<CourseDetailsView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CourseDetailsCubit(CourseDetailsRepo())..checkEnrollment(
            userId: Supabase.instance.client.auth.currentUser!.id,
            courseId: widget.courseModel.id,
          ),
      child: BlocConsumer<CourseDetailsCubit, CourseDetailsState>(
        listener: (context, state) {
          if (state is FailureCourseDetailsState) {
            SnackBarMessage(context: context, text: state.errMsg.toString());
          }
          if (state is EnrolledCourseDetailsState) {
            SnackBarMessage(
              context: context,
              text: 'Enrolled Successfully',
              backgroundColor: Colors.green,
            );
          }
          // if (state is AlreadyEnrolledCourseDetailsState) {
          //   SnackBarMessage(
          //     context: context,
          //     text: 'Already Enrolled',
          //     backgroundColor: Colors.green,
          //   );
          // }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              iconTheme: const IconThemeData(color: Colors.white),
              backgroundColor: AppColors.primaryColor,
              title: CustomTextWidget(
                text: 'Course Details',
                style: AppTextStyles.s20bold(),
              ),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.only(left: 12, right: 12, top: 8),
              physics: const BouncingScrollPhysics(),
              child: CourseDetailsBody(courseModel: widget.courseModel),
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 8, right: 8),
              child:
                  state is LoadingCourseDetailsState ||
                      state is InitialCourseDetailsState
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    )
                  // : state is InitialCourseDetailsState
                  // ? SizedBox()
                  /////عشان اول  ما اليوزر اللي هو بالفعل عامل انروللل
                  ///لما يفتح الصفحه دي تاني ميبانش
                  ///زرار الانرولل الاول وبعدها علطول يتحول الى زرار انرولل غير مفعل
                  : state is AlreadyEnrolledCourseDetailsState ||
                        state is EnrolledCourseDetailsState
                  ? CustomButton(
                      text: 'Enrolled',
                      style: AppTextStyles.s14w600().copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      onPressed: null,
                    )
                  : (state is NotEnrolledCourseDetailsState ||
                        state is InitialCourseDetailsState ||
                        state is FailureCourseDetailsState)
                  ? CustomButton(
                      text: 'Enroll Course',
                      style: AppTextStyles.s14w600().copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      onPressed: () {
                        context.read<CourseDetailsCubit>().enrollCourse(
                          courseId: widget.courseModel.id,
                          userId: Supabase.instance.client.auth.currentUser!.id,
                        );
                      },
                    )
                  : const SizedBox(),
            ),
          );
        },
      ),
    );
  }
}

class CourseDetailsBody extends StatelessWidget {
  const CourseDetailsBody({super.key, required this.courseModel});

  final CourseModel courseModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.30,
            courseModel.image,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 8),
          child: CustomTextWidget(
            text: courseModel.title,
            style: AppTextStyles.s20bold().copyWith(
              color: Colors.black,
              fontSize: 24,
            ),
          ),
        ),
        CustomTextWidget(
          text: '${courseModel.price} EGP',
          style: AppTextStyles.s20bold().copyWith(
            color: const Color(0xff22C55E),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 16),
                      child: CustomTextWidget(
                        text: 'Description',
                        style: AppTextStyles.s18w600().copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    CustomTextWidget(
                      text: courseModel.desc,
                      style: AppTextStyles.s16w400gr().copyWith(
                        color: const Color(0xff475569),
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// import 'package:e_learning_app/core/constants/app_colors.dart';
// import 'package:e_learning_app/core/function.dart';
// import 'package:e_learning_app/core/theme/app_text_styles.dart';
// import 'package:e_learning_app/features/auth/presentation/widgets/custom_button.dart';
// import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
// import 'package:e_learning_app/features/course_details/data/repo/course_details_repo.dart';
// import 'package:e_learning_app/features/course_details/presentation/cubit/course_details_cubit.dart';
// import 'package:e_learning_app/features/course_details/presentation/cubit/course_details_state.dart';
// import 'package:e_learning_app/features/home/data/models/course_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class CourseDetailsView extends StatefulWidget {
//   const CourseDetailsView({super.key, required this.courseModel});
//   final CourseModel courseModel;

//   @override
//   State<CourseDetailsView> createState() => _CourseDetailsViewState();
// }

// class _CourseDetailsViewState extends State<CourseDetailsView> {
//   late CourseDetailsCubit cubit;
//   // @override
//   // void initState() {
//   //   super.initState();
//   //   cubit = CourseDetailsCubit(CourseDetailsRepo());

//   //   // 👇 Check enrollment status when screen opens
//   //   cubit.checkEnrollment(
//   //     userId: Supabase.instance.client.auth.currentUser!.id,
//   //     courseId: widget.courseModel.id,
//   //   );
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       //create: (context) => CourseDetailsCubit(CourseDetailsRepo()),
//       create: (context) => CourseDetailsCubit(CourseDetailsRepo()),
//       child: BlocConsumer<CourseDetailsCubit, CourseDetailsState>(
//         listener: (context, state) {
//           if (state is FailureCourseDetailsState) {
//             SnackBarMessage(context: context, text: state.errMsg.toString());
//           }
//           if (state is EnrolledCourseDetailsState) {
//             SnackBarMessage(
//               context: context,
//               text: ' Enrolled Success ',
//               backgroundColor: Colors.green,
//             );
//           }

//           if (state is AlreadyEnrolledCourseDetailsState) {
//             SnackBarMessage(
//               context: context,
//               text: ' Already Enrolled ',
//               backgroundColor: Colors.green,
//             );
//           }
//         },
//         builder: (context, state) {
//           return Scaffold(
//             appBar: AppBar(
//               iconTheme: IconThemeData(color: Colors.white),
//               backgroundColor: AppColors.primaryColor,
//               title: CustomTextWidget(
//                 text: 'Course Details',
//                 style: AppTextStyles.s20bold(),
//               ),
//             ),
//             body: SingleChildScrollView(
//               padding: const EdgeInsets.only(left: 12, right: 12, top: 8),
//               physics: BouncingScrollPhysics(),
//               child: CourseDetailsBody(courseModel: widget.courseModel),
//             ),
//             bottomNavigationBar: Padding(
//               padding: const EdgeInsets.only(left: 8, bottom: 8, right: 8),

//               child: state is LoadingCourseDetailsState
//                   ? Center(
//                       child: CircularProgressIndicator(
//                         color: AppColors.primaryColor,
//                       ),
//                     )
//                   : state is AlreadyEnrolledCourseDetailsState
//                   ? CustomButton(
//                       text: 'Already Enrolled',
//                       style: AppTextStyles.s14w600().copyWith(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),

//                       onPressed: null,
//                     )
//                   : state is NotEnrolledCourseDetailsState
//                   ? CustomButton(
//                       text: 'Start Course',
//                       style: AppTextStyles.s14w600().copyWith(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),

//                       onPressed: () {
//                         context.read<CourseDetailsCubit>().enrollCourse(
//                           courseId: widget.courseModel.id,
//                           userId: Supabase.instance.client.auth.currentUser!.id,
//                         );
//                       },
//                     )
//                   : SizedBox(),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class CourseDetailsBody extends StatelessWidget {
//   const CourseDetailsBody({super.key, required this.courseModel});

//   final CourseModel courseModel;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: Image.network(
//             width: MediaQuery.of(context).size.width,
//             height: MediaQuery.of(context).size.height * 0.30,
//             courseModel.image,
//             fit: BoxFit.cover,
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.only(top: 24, bottom: 8),
//           child: CustomTextWidget(
//             text: courseModel.title,
//             style: AppTextStyles.s20bold().copyWith(
//               color: Colors.black,
//               fontSize: 24,
//             ),
//           ),
//         ),
//         CustomTextWidget(
//           text: '${courseModel.price}EGP',
//           style: AppTextStyles.s20bold().copyWith(color: Color(0xff22C55E)),
//         ),
//         Padding(
//           padding: const EdgeInsets.only(top: 24),
//           child: SizedBox(
//             width: MediaQuery.of(context).size.width,

//             child: Card(
//               elevation: 2,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(top: 8, bottom: 16),
//                       child: CustomTextWidget(
//                         text: 'Descriptios',
//                         style: AppTextStyles.s18w600().copyWith(
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     CustomTextWidget(
//                       text: courseModel.desc,
//                       style: AppTextStyles.s16w400gr().copyWith(
//                         color: Color(0xff475569),
//                         fontWeight: FontWeight.w100,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:e_learning_app/features/course_details/data/repo/course_details_repo.dart';
import 'package:e_learning_app/features/course_details/presentation/cubit/course_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseDetailsCubit extends Cubit<CourseDetailsState> {
  final CourseDetailsRepo courseDetailsRepo;
  CourseDetailsCubit(this.courseDetailsRepo)
    : super(InitialCourseDetailsState());
  Future<void> enrollCourse({
    required String courseId,
    required String userId,
  }) async {
    emit(LoadingCourseDetailsState());

    final res = await courseDetailsRepo.enrollCourse(
      userId: userId,
      courseId: courseId,
    );
    res.fold((error) {
      if (error == 'Already Enrolled') {
        emit(AlreadyEnrolledCourseDetailsState());
      } else {
        emit(FailureCourseDetailsState(error.toString()));
      }
    }, (success) => emit(EnrolledCourseDetailsState()));
  }

  // 👇 ميثود جديدة: تحقق من تسجيل المستخدم مسبقًا
  Future<void> checkEnrollment({
    required String userId,
    required String courseId,
  }) async {
    final isEnrolled = await courseDetailsRepo.checkEnrollment(
      userId: userId,
      courseId: courseId,
    );
    isEnrolled.fold(
      (error) {
        emit(FailureCourseDetailsState(error.toString()));
      },
      (isEnrolled) {
        if (isEnrolled) {
          emit(AlreadyEnrolledCourseDetailsState());
        } else {
          emit(NotEnrolledCourseDetailsState());
        }
      },
    );
    // if (isEnrolled) {
    //   emit(AlreadyEnrolledCourseDetailsState());
    // } else {
    //   emit(InitialCourseDetailsState());
    // }
  }
}

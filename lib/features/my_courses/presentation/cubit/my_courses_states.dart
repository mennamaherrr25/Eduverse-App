import 'package:e_learning_app/features/home/data/models/course_model.dart';

abstract class MyCoursesStates {}

class InitialMyCoursesStates extends MyCoursesStates {}

class LoadingMyCoursesStates extends MyCoursesStates {}

class LoadedMyCoursesStates extends MyCoursesStates {
  final List< CourseModel> coursesList;
  LoadedMyCoursesStates({required this.coursesList});
}

class FailureMyCoursesStates extends MyCoursesStates {
  final String errMsg;
  FailureMyCoursesStates({required this.errMsg});
}

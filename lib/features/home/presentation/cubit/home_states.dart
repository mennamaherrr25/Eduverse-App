import 'package:e_learning_app/features/home/data/models/course_model.dart';

abstract class HomeStates {}

class InitialHomeState extends HomeStates {}

class LoadingHomeState extends HomeStates {}

class LoadedHomeState extends HomeStates {
  final List<CourseModel> courseList;
  LoadedHomeState({required this.courseList});
}

class FailureHomeState extends HomeStates {
  final String errMsg;
  FailureHomeState(this.errMsg);
}

/////////////////////////////2////////////////
// class LoadedUserNameState extends HomeStates {
//   final String name;
//   LoadedUserNameState(this.name);
// }

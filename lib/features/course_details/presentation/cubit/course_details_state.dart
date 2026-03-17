abstract class CourseDetailsState {}

class InitialCourseDetailsState extends CourseDetailsState {}

class LoadingCourseDetailsState extends CourseDetailsState {}

class EnrolledCourseDetailsState extends CourseDetailsState {}

class FailureCourseDetailsState extends CourseDetailsState {
  String errMsg;
  FailureCourseDetailsState(this.errMsg);
}

class AlreadyEnrolledCourseDetailsState extends CourseDetailsState {}

class NotEnrolledCourseDetailsState extends CourseDetailsState {}

import 'package:e_learning_app/features/course_videos/data/models/video_model.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';

abstract class CourseVideosStates {}

class InitialCourseVideosStates extends CourseVideosStates {}

class LoadingCourseVideosStates extends CourseVideosStates {}

class LoadedCourseVideosStates extends CourseVideosStates {
  final List<VideoModel> videosList;
  LoadedCourseVideosStates({required this.videosList});
}

class FailureCourseVideosStates extends CourseVideosStates {
  final String errMsg;
  FailureCourseVideosStates({required this.errMsg});
}

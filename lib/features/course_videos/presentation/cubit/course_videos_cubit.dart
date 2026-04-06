import 'package:e_learning_app/features/course_videos/data/repo/videos_Repo.dart';
import 'package:e_learning_app/features/course_videos/presentation/cubit/course_videos_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseVideosCubit extends Cubit<CourseVideosStates> {
  CourseVideosCubit(this.videosRepo) : super(InitialCourseVideosStates());
  final VideosRepo videosRepo;
  Future<void> getVideosCubit({required String courseId}) async {
    emit(LoadingCourseVideosStates());
    final res = await videosRepo.getVideos(courseId: courseId);
    res.fold(
      (error) {
        emit(FailureCourseVideosStates(errMsg: error.toString()));
      },
      (videos) {
        emit(LoadedCourseVideosStates(videosList: videos));
      },
    );
  }
}

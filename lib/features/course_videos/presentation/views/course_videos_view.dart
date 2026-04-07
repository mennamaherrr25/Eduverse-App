import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/course_videos/data/models/video_model.dart';
import 'package:e_learning_app/features/course_videos/data/repo/videos_Repo.dart';
import 'package:e_learning_app/features/course_videos/presentation/cubit/course_videos_cubit.dart';
import 'package:e_learning_app/features/course_videos/presentation/cubit/course_videos_states.dart';
import 'package:e_learning_app/features/course_videos/presentation/views/video_player_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseVideosView extends StatelessWidget {
  const CourseVideosView({super.key, required this.courseId, required this.courseImage});
  final String courseId;
  final String courseImage;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CourseVideosCubit(VideosRepo())..getVideosCubit(courseId: courseId),
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: AppColors.primaryColor,
          title: CustomTextWidget(
            text: 'Course Videos',
            style: AppTextStyles.s20bold(),
          ),
        ),
        body: BlocBuilder<CourseVideosCubit, CourseVideosStates>(
          builder: (context, state) {
            if (state is LoadingCourseVideosStates) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }
            if (state is FailureCourseVideosStates) {
              return Center(
                child: Text(
                  state.errMsg.toString(),
                  style: AppTextStyles.s18bold(),
                ),
              );
            }
            if (state is LoadedCourseVideosStates) {
              return state.videosList.isEmpty
                  ? Center(
                      child: Text(
                        'No Videos Enrolled',
                        style: AppTextStyles.s18bold(),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.only(
                        left: 8,
                        right: 8,
                        top: 8,
                        bottom: 8,
                      ),
                      physics: BouncingScrollPhysics(),
                      itemCount: state.videosList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return VideoCard(videoModel: state.videosList[index], image: courseImage,);
                      },
                    );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class VideoCard extends StatelessWidget {
  const VideoCard({super.key, required this.videoModel, required this.image});
  final VideoModel videoModel;
  final String image;
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, top: 4),
      child: Card(
        shadowColor: AppColors.primaryColor,
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 4, left: 6, right: 6),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return VideoPlayerView(videoModel: videoModel);
                  },
                ),
              );
            },
            contentPadding: EdgeInsets.zero,
            leading: SizedBox(
              height: 100,
              width: 70,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  image,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            title: CustomTextWidget(
              text: videoModel.title,
              style: AppTextStyles.s16boldrg(),
            ),
            subtitle: CustomTextWidget(
              text: videoModel.desc,
              style: AppTextStyles.s12rg(),
            ),
            trailing: Icon(
              Icons.play_circle_filled_rounded,
              size: 36,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}

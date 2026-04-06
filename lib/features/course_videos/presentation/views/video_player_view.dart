import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/course_videos/data/models/video_model.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerView extends StatefulWidget {
  const VideoPlayerView({super.key, required this.videoModel});
  final VideoModel videoModel;

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView> {
  late FlickManager flickManager;

  @override
  void initState() {
    super.initState();

    flickManager = FlickManager(
      videoPlayerController:
          VideoPlayerController.networkUrl(
              Uri.parse(widget.videoModel.videoUrl),
            )
            ..initialize().then((onValue) {
              setState(() {});
            }),
    );
  }

  @override
  void dispose() {
    flickManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = flickManager.flickVideoManager?.videoPlayerController;
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryColor,
        title: CustomTextWidget(
          text: widget.videoModel.title,
          style: AppTextStyles.s20bold(),
        ),
      ),
      body: controller == null || !controller.value.isInitialized
          ? Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            )
          : controller.value.hasError
          ? Center(
              child: Text('Something Wrong', style: AppTextStyles.s18bold()),
            )
          : Padding(
              padding: const EdgeInsets.all(8),
              child: ListView(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: controller.value.aspectRatio,
                      child: FlickVideoPlayer(flickManager: flickManager),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Card(
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 8,
                                bottom: 16,
                              ),
                              child: CustomTextWidget(
                                text: 'Description',
                                style: AppTextStyles.s18w600().copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            CustomTextWidget(
                              text: widget.videoModel.desc,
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
                ],
              ),
            ),
    );
  }
}

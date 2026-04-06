import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/course_videos/data/models/video_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VideosRepo {
  final sup = Supabase.instance.client;
  
  Future<Either<String, List<VideoModel>>> getVideos({required String courseId}) async {
    try {
      final res = await sup.from('videos').select().eq('course_id', courseId);
final List<VideoModel> videosList = [];
      for (var video in res) {
        videosList.add(VideoModel.frromjson(video));
      }

      return right(videosList);
    } catch (e) {
      return left(e.toString());
    }
  }
}

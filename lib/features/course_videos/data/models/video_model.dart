class VideoModel {
  final String title;
  final String desc;
  final String videoUrl;
  final String id;

  VideoModel({
    required this.title,
    required this.desc,
    required this.videoUrl,
    required this.id,
  });

  factory VideoModel.frromjson(Map<String, dynamic> jsonData) {
    return VideoModel(
      desc: jsonData['desc'],
      title: jsonData['title'],
      videoUrl: jsonData['video_url'],
      id: jsonData['id'],
    );
  }
}

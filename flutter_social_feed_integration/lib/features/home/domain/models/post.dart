class Post {
  final String id;
  final String videoUrl;
  final String description;

  Post({
    required this.id,
    required this.videoUrl,
    required this.description, required String title,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'].toString(),
      videoUrl: json['video_url'] ?? "",   // adjust based on API field
      description: json['description'] ?? "", title: '',
    );
  }
}

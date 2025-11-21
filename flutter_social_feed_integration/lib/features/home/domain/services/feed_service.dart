
import 'package:flutter_social_feed_integration/core/network/api_client.dart';

import '../models/post.dart';


class FeedService {
  final ApiClient client;
  static const String endpoint = "https://api.socialverseapp.com/feed";

  FeedService(this.client);

  Future<List<Post>> fetchFeed(int page, int pageSize) async {
    try {
      final response = await client.get(
        "$endpoint?page=$page&page_size=$pageSize",
      );

      if (response != null && response['data'] != null) {
        final List<dynamic> items = response['data'];
        return items.map((json) => Post.fromJson(json)).toList();
      } else {
        return _getSampleVideos(); // fallback when API empty
      }
    } catch (e) {
      print("Error fetching feed: $e");
      return _getSampleVideos(); // fallback on error
    }
  }

  List<Post> _getSampleVideos() {
    return [
      Post(
        id: "1",
        title: "Sample Local Video1",
        description: "kolkata santos mitra square",
        videoUrl: "assets/video/sample1.mp4",
      ),
      Post(
        id: "2",
        title: "Sample Local Video2",
        description: "#sky view",
        videoUrl: "assets/video/sample4.mp4",
      ),
      Post(
        id: "3",
        title: "Sample Local Video3",
        description: "@night view",
        videoUrl: "assets/video/sample5.mp4",
      ),
      Post(
        id: "4",
        title: "Sample Local Video4",
        description: "@as music",
        videoUrl: "assets/video/sample6.mp4",
      ),
      Post(
        id: "5",
        title: "Sample Local Video5",
        description: "@hills view",
        videoUrl: "assets/video/sample7.mp4",
      ),
      Post(
        id: "6",
        title: "Durgapuja special1",
        description: "#Maa Durga Aroti",
        videoUrl: "assets/video/sample8.mp4",
      ),
      Post(
        id: "7",
        title: "Durgapuja special2",
        description: "#maa Durga Agomoni",
        videoUrl: "assets/video/sample9.mp4",
      ),
      Post(
        id: "8",
        title: "Durgapuja special3",
        description: "#Kolkata View of Puja Time",
        videoUrl: "assets/video/sample10.mp4",
      ),
      Post(
        id: "9",
        title: "Durgapuja special4",
        description: "@coming soon",
        videoUrl: "assets/video/sample11.mp4",
      ),
      Post(
        id: "10",
        title: "Durgapuja special5",
        description: "@morning time used this sound",
        videoUrl: "assets/video/sample12.mp4",
      ),
      Post(
        id: "11",
        title: "local video",
        description: "####",
        videoUrl: "assets/video/sample14.mp4",
      ),

    ];
  }
}

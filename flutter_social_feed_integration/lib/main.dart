import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'feed_page.dart';
void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Feed',
      theme: ThemeData.dark(),
      home: const FeedPage(
        videoUrls: [
          "assets/video/sample1.mp4",
          "assets/video/sample4.mp4",
          "assets/video/sample5.mp4",
          "assets/video/sample6.mp4",
          "assets/video/sample8.mp4",
          "assets/video/sample9.mp4",
          "assets/video/sample10.mp4",
          "assets/video/sample11.mp4",
          "assets/video/sample12.mp4",
          "assets/video/sample14.mp4",
        ],
      ),
    );
  }
}

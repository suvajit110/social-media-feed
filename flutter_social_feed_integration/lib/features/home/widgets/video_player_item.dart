
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_social_feed_integration/core/video/video_manager.dart';

import '../domain/models/post.dart';

class VideoPlayerItem extends StatefulWidget {
  final Post post;
  final int index;

  const VideoPlayerItem({super.key, required this.post, required this.index});

  @override
  State<VideoPlayerItem> createState() => _VideoPlayerItemState();
}

class _VideoPlayerItemState extends State<VideoPlayerItem>
    with WidgetsBindingObserver {
  static final VideoManager manager = VideoManager();
  VideoPlayerController? controller;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initVideo();
  }
     
  Future<void> _initVideo() async {
    await manager.setCurrent(widget.post.videoUrl);
    controller = manager.current;
    if (controller != null) {
      setState(() {
        _initialized = true;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _becomeInvisible() async {
    await manager.pauseCurrent();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (controller != null) {
          if (controller!.value.isPlaying) {
            await manager.pauseCurrent();
          } else {
            await manager.playCurrent();
          }
          setState(() {});
        }
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Video
          _initialized && controller != null
              ? FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: controller!.value.size.width,
                    height: controller!.value.size.height,
                    child: VideoPlayer(controller!),
                  ),
                )
              : const Center(child: CircularProgressIndicator()),

          // Caption / description
          Positioned(
            left: 12,
            bottom: 24,
            child: Text(
              widget.post.description,
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

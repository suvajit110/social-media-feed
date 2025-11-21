import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:share_plus/share_plus.dart';
import 'action_buttons.dart';




class FeedPage extends StatefulWidget {
  final List<String> videoUrls;

  const FeedPage({Key? key, required this.videoUrls}) : super(key: key);

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: widget.videoUrls.length,
      itemBuilder: (context, index) {
        return SingleVideoPlayer(videoUrl: widget.videoUrls[index]);
      },
    );
  }
}

class SingleVideoPlayer extends StatefulWidget {
  final String videoUrl;

  const SingleVideoPlayer({Key? key, required this.videoUrl}) : super(key: key);

  @override
  State<SingleVideoPlayer> createState() => _SingleVideoPlayerState();
}

class _SingleVideoPlayerState extends State<SingleVideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🎥 Video background
        Positioned.fill(
          child: _controller.value.isInitialized
              ? FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                )
              : const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
        ),

        // ❤️ 💬 🔗 Buttons
        Positioned(
          right: 10,
          bottom: 80,
          child: ActionButtons(
            onLike: () => debugPrint("Liked!"),
            onComment: () => debugPrint("Comment clicked!"),
            onShare: () => Share.share("Check out this video: ${widget.videoUrl}"),
          ),
        ),
      ],
    );
  }
}

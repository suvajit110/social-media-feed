
import 'package:video_player/video_player.dart';

class VideoManager {
  VideoPlayerController? _current;
  VideoPlayerController? _next;
  String? _currentUrl;
  String? _nextUrl;

  VideoPlayerController? get current => _current;
  VideoPlayerController? get next => _next;

  Future<void> setCurrent(String url) async {
    if (_currentUrl == url) return;
    await _dispose(_current);
    _currentUrl = url;
    _current = VideoPlayerController.network(url);
    await _current!.initialize();
    _current!.setLooping(true);
    _current!.setVolume(1.0); // Enable sound
    await _current!.play();   // Autoplay video
  }

  Future<void> preloadNext(String url) async {
    if (_nextUrl == url) return;
    await _dispose(_next);
    _nextUrl = url;
    _next = VideoPlayerController.network(url);
    try {
      await _next!.initialize();
      _next!.setLooping(true);
      _next!.setVolume(1.0); // Enable sound for next video as well
    } catch (_) {
      await _dispose(_next);
    }
  }

  Future<void> promoteNext() async {
    if (_next == null) return;
    await _dispose(_current);
    _current = _next;
    _currentUrl = _nextUrl;
    _next = null;
    _nextUrl = null;
  }

  Future<void> playCurrent() async {
    if (_current == null) return;
    await _current!.play();
  }

  Future<void> pauseCurrent() async {
    if (_current == null) return;
    await _current!.pause();
  }

  Future<void> _dispose(VideoPlayerController? c) async {
    if (c == null) return;
    try {
      await c.pause();
    } catch (_) {}
    try {
      await c.dispose();
    } catch (_) {}
  }

  Future<void> disposeAll() async {
    await _dispose(_current);
    await _dispose(_next);
    _current = null;
    _next = null;
    _currentUrl = null;
    _nextUrl = null;
  }
}

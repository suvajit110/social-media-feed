import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/video_player_item.dart';
import '../providers/feed_provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(feedNotifierProvider.notifier).loadInitial();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await ref.read(feedNotifierProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedNotifierProvider);

    if (state.isLoading && state.posts.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (state.error != null && state.posts.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('Error: ${state.error}'),
            ElevatedButton(onPressed: () => ref.read(feedNotifierProvider.notifier).loadInitial(), child: const Text('Retry'))
          ]),
        ),
      );
    }

    if (state.posts.isEmpty) {
      return const Scaffold(body: Center(child: Text('No posts')));
    }

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: state.hasMore ? state.posts.length + 1 : state.posts.length,
          onPageChanged: (index) {
            if (index >= state.posts.length - 2 && state.hasMore) {
              ref.read(feedNotifierProvider.notifier).loadMore();
            }
          },
          itemBuilder: (context, index) {
            if (index >= state.posts.length) {
              if (state.isLoadingMore) return const Center(child: CircularProgressIndicator());
              return const Center(child: Text('No more posts'));
            }
            final post = state.posts[index];
            return VisibilityDetector(
              key: Key(post.id),
              onVisibilityChanged: (info) {
                if (info.visibleFraction > 0.5) {
                  // preload hint
                }
              },
              child: VideoPlayerItem(post: post, index: index),
            );
          },
        ),
      ),
    );
  }
}

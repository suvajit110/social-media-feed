import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/post.dart';
import '../domain/services/feed_service.dart';
import 'package:flutter_social_feed_integration/core/network/api_client.dart';

final feedRepositoryProvider = Provider<FeedService>((ref) {
  return FeedService(ApiClient());
});

class FeedState {
  final List<Post> posts;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final int page;
  final bool hasMore;

  FeedState({
    required this.posts,
    required this.isLoading,
    required this.isLoadingMore,
    this.error,
    required this.page,
    required this.hasMore,
  });

  FeedState.initial()
      : posts = [],
        isLoading = false,
        isLoadingMore = false,
        error = null,
        page = 1,
        hasMore = true;

  FeedState copyWith({
    List<Post>? posts,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    int? page,
    bool? hasMore,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error ?? this.error,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class FeedNotifier extends StateNotifier<FeedState> {
  final FeedService service;
  static const int pageSize = 10;

  FeedNotifier(this.service) : super(FeedState.initial());

  Future<void> loadInitial() async {
    state = state.copyWith(isLoading: true, error: null, page: 1);
    try {
      final posts = await service.fetchFeed(1, pageSize);
      state = state.copyWith(
        posts: posts,
        isLoading: false,
        page: 1,
        hasMore: posts.length == pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refresh() async {
    await loadInitial();
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    final next = state.page + 1;
    try {
      final posts = await service.fetchFeed(next, pageSize);
      final combined = [...state.posts, ...posts];
      state = state.copyWith(
        posts: combined,
        isLoadingMore: false,
        page: next,
        hasMore: posts.length == pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }
}

final feedNotifierProvider =
    StateNotifierProvider<FeedNotifier, FeedState>((ref) {
  final service = ref.watch(feedRepositoryProvider);
  return FeedNotifier(service);
});

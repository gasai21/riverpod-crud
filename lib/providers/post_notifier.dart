import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_crud_app/models/post.dart';
import 'package:riverpod_crud_app/services/api_service.dart';

class PostNotifier extends StateNotifier<AsyncValue<List<Post>>> {
  final ApiService _apiService;

  PostNotifier(this._apiService) : super(const AsyncValue.loading()) {
    loadPosts();
  }

  // Load semua posts
  Future<void> loadPosts() async {
    state = const AsyncValue.loading();
    try {
      final posts = await _apiService.getPosts();
      state = AsyncValue.data(posts);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  // Tambah Post Baru
  Future<void> addPost(Post post) async {
    try {
      final newPost = await _apiService.createPost(post);
      state.whenData((post) {
        state = AsyncValue.data([newPost, ...post]);
      });
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  // Update Post
  Future<void> updatePost(Post post) async {
    try {
      final updatePost = await _apiService.updatePost(post);
      state.whenData((post) {
        final updatePosts = post.map((p) {
          return p.id == updatePost.id ? updatePost : p;
        }).toList();
        state = AsyncValue.data(updatePosts);
      });
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  // Hapus Post
  Future<void> deletePost(int id) async {
    try {
      await _apiService.deletePost(id);
      state.whenData((posts) {
        final updatedPosts = posts.where((p) => p.id != id).toList();
        state = AsyncValue.data(updatedPosts);
      });
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

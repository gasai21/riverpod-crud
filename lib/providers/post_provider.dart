import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_crud_app/models/post.dart';
import 'package:riverpod_crud_app/providers/post_notifier.dart';
import 'package:riverpod_crud_app/services/api_service.dart';

// Provider untuk ApiService
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

// Provider untuk PostNotifier
final postProvider =
    StateNotifierProvider<PostNotifier, AsyncValue<List<Post>>>((ref) {
      final apiService = ref.watch(apiServiceProvider);
      return PostNotifier(apiService);
    });

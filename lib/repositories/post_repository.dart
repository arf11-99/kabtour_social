// lib/repositories/post_repository.dart
import 'package:get_storage/get_storage.dart';
import '../models/post.dart';

class PostRepository {
  final _box = GetStorage();
  final String _key = 'posts';

  // simpan list posts
  Future<void> savePosts(List<Post> posts) async {
    final data = posts.map((p) => p.toJson()).toList();
    await _box.write(_key, data);
  }

  // ambil list posts
  List<Post> loadPosts() {
    final data = _box.read(_key) ?? [];
    return (data as List).map((json) => Post.fromJson(json)).toList();
  }
}

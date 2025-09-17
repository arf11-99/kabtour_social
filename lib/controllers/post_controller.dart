// lib/controllers/post_controller.dart
import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import '../models/post.dart';

class PostController extends GetxController {
  var posts = <Post>[].obs;

  // --- Search & Sort ---
  var searchQuery = ''.obs;
  var sortType = 'Terbaru'.obs;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  // ===== CRUD =====
  void addPost(String title, String content, String imagePath) {
    final newPost = Post(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      content: content,
      imagePath: imagePath,
    );
    posts.add(newPost);
    savePosts();
  }

  void deletePost(int id) {
    posts.removeWhere((p) => p.id == id);
    savePosts();
  }

  void editPost(int id, String newTitle, String newContent) {
    final index = posts.indexWhere((p) => p.id == id);
    if (index != -1) {
      posts[index] = posts[index].copyWith(
        title: newTitle,
        content: newContent,
      );
      posts.refresh();
      savePosts();
    }
  }

  void archivePost(int id) {
    final index = posts.indexWhere((p) => p.id == id);
    if (index != -1) {
      posts[index] = posts[index].copyWith(isArchived: true);
      posts.refresh();
      savePosts();
    }
  }

  void unarchivePost(int id) {
    final index = posts.indexWhere((p) => p.id == id);
    if (index != -1) {
      posts[index] = posts[index].copyWith(isArchived: false);
      posts.refresh();
      savePosts();
    }
  }

  // ===== Search & Sort =====
  void setSearchQuery(String query) {
    searchQuery.value = query.toLowerCase();
  }

  void setSortType(String type) {
    sortType.value = type;
  }

  List<Post> sortPosts(List<Post> inputPosts) {
    final sorted = List<Post>.from(inputPosts);

    switch (sortType.value) {
      case 'Terbaru':
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'Terlama':
        sorted.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case 'Judul A-Z':
        sorted.sort((a, b) =>
            a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case 'Judul Z-A':
        sorted.sort((a, b) =>
            b.title.toLowerCase().compareTo(a.title.toLowerCase()));
        break;
    }
    return sorted;
  }

  // ===== Persistence =====
  Future<File> _getLocalFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/posts.json');
  }

  Future<void> savePosts() async {
    final file = await _getLocalFile();
    final jsonList = posts.map((p) => p.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }

  Future<void> loadPosts() async {
    try {
      final file = await _getLocalFile();
      if (await file.exists()) {
        final content = await file.readAsString();
        final jsonList = jsonDecode(content) as List;
        posts.value = jsonList.map((e) => Post.fromJson(e)).toList();
      }
    } catch (e) {
      print('Error loadPosts: $e');
    }
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';
import '../models/post.dart';

class ContentManagerScreen extends StatelessWidget {
  final controller = Get.find<PostController>();

  void _showEditDialog(BuildContext context, Post post) {
    final titleController = TextEditingController(text: post.title);
    final contentController = TextEditingController(text: post.content);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text('Edit Post', style: TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: contentController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Konten',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8))),
            onPressed: () {
              controller.editPost(
                  post.id, titleController.text, contentController.text);
              Navigator.pop(context);
            },
            child: Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<Post> posts, BuildContext context) {
    final filteredPosts = posts.where((p) {
      final q = controller.searchQuery.value.toLowerCase();
      return p.title.toLowerCase().contains(q);
    }).toList();

    final sortedPosts = controller.sortPosts(filteredPosts);

    if (sortedPosts.isEmpty) {
      return Center(child: Text('Tidak ada data'));
    }

    return ListView.builder(
      padding: EdgeInsets.all(8),
      itemCount: sortedPosts.length,
      itemBuilder: (context, index) {
        final post = sortedPosts[index];
        return Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          margin: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: ListTile(
            contentPadding: EdgeInsets.all(12),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(post.imagePath),
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              post.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              post.isArchived ? '📦 Arsip' : post.content,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: PopupMenuButton<String>(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              onSelected: (value) {
                if (value == 'edit') {
                  _showEditDialog(context, post);
                } else if (value == 'archive') {
                  controller.archivePost(post.id);
                } else if (value == 'unarchive') {
                  controller.unarchivePost(post.id);
                } else if (value == 'delete') {
                  controller.deletePost(post.id);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                if (!post.isArchived)
                  PopupMenuItem(value: 'archive', child: Text('Arsip')),
                if (post.isArchived)
                  PopupMenuItem(value: 'unarchive', child: Text('Pulihkan')),
                PopupMenuItem(value: 'delete', child: Text('Hapus')),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortOptions = ['Terbaru', 'Terlama', 'Judul A-Z', 'Judul Z-A'];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Kelola Konten'),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(150),
            child: Column(
              children: [
                // Search TextField
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                  child: TextField(
                    onChanged: (value) => controller.setSearchQuery(value),
                    decoration: InputDecoration(
                      hintText: 'Cari berdasarkan judul...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                ),
                // Dropdown Sort
                Obx(() => Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 4.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: DropdownButton<String>(
                          value: controller.sortType.value,
                          onChanged: (value) {
                            if (value != null) controller.setSortType(value);
                          },
                          items: sortOptions
                              .map((option) => DropdownMenuItem(
                                    value: option,
                                    child: Text(option),
                                  ))
                              .toList(),
                          isExpanded: true,
                          underline: SizedBox(),
                        ),
                      ),
                    )),
                TabBar(
                  labelStyle: TextStyle(fontWeight: FontWeight.bold),
                  tabs: [
                    Tab(text: 'Semua'),
                    Tab(text: 'Aktif'),
                    Tab(text: 'Arsip'),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: Obx(() {
          final allPosts = controller.posts;
          final activePosts =
              controller.posts.where((p) => !p.isArchived).toList();
          final archivedPosts =
              controller.posts.where((p) => p.isArchived).toList();

          return TabBarView(
            children: [
              _buildList(allPosts, context),
              _buildList(activePosts, context),
              _buildList(archivedPosts, context),
            ],
          );
        }),
      ),
    );
  }
}

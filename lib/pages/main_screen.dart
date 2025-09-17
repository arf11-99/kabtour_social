// lib/pages/main_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';
import 'detail_screen.dart';
import 'content_creation_screen.dart';
import 'content_manager_screen.dart';

class MainScreen extends StatelessWidget {
  final controller = Get.find<PostController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(() {
          // 🔹 filter hanya post yang belum diarsipkan
          final visiblePosts =
              controller.posts.where((p) => !p.isArchived).toList();

          if (visiblePosts.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada post',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: visiblePosts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final post = visiblePosts[index];
              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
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
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      post.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ),
                  onTap: () => Get.to(() => DetailScreen(post: post)),
                ),
              );
            },
          );
        }),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: 'create',
            onPressed: () => Get.to(() => ContentCreationScreen()),
            icon: const Icon(Icons.add),
            label: const Text('Buat Konten'),
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            heroTag: 'manager',
            onPressed: () => Get.to(() => ContentManagerScreen()),
            icon: const Icon(Icons.manage_accounts),
            label: const Text('Kelola Konten'),
          ),
        ],
      ),
    );
  }
}

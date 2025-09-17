// lib/pages/detail_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';
import '../models/post.dart';

class DetailScreen extends StatelessWidget {
  final Post post;
  DetailScreen({required this.post});

  final controller = Get.find<PostController>();

  void _showEditDialog(BuildContext context, Post updatedPost) {
    final titleController = TextEditingController(text: updatedPost.title);
    final contentController = TextEditingController(text: updatedPost.content);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Edit Post'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Judul'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'Konten'),
                maxLines: 4,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              controller.editPost(
                  updatedPost.id, titleController.text, contentController.text);
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ambil post terbaru dari controller supaya update real-time
    final updatedPost =
        controller.posts.firstWhereOrNull((p) => p.id == post.id) ?? post;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Post'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar dengan border radius
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(
                  File(updatedPost.imagePath),
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              // Judul
              Text(
                updatedPost.title,
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Dibuat pada: ${updatedPost.createdAt.toLocal()}',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              const SizedBox(height: 20),
              // Konten
              Text(
                updatedPost.content,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 40),
              // Aksi tombol di bawah
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _showEditDialog(context, updatedPost),
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: updatedPost.isArchived
                          ? Colors.green
                          : Colors.orange,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      updatedPost.isArchived
                          ? controller.unarchivePost(updatedPost.id)
                          : controller.archivePost(updatedPost.id);
                      Get.back();
                    },
                    icon: Icon(updatedPost.isArchived
                        ? Icons.unarchive
                        : Icons.archive),
                    label: Text(updatedPost.isArchived ? 'Pulihkan' : 'Arsip'),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      controller.deletePost(updatedPost.id);
                      Get.back();
                    },
                    icon: const Icon(Icons.delete),
                    label: const Text('Hapus'),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

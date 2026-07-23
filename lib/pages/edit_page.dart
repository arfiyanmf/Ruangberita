import 'package:flutter/material.dart';
import '../models/news.dart';
import '../services/api_service.dart';

class EditPage extends StatefulWidget {
  final News news;
  const EditPage({super.key, required this.news});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.news.title);
    _descController =
        TextEditingController(text: widget.news.description ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _updateNews() async {
    final newTitle = _titleController.text.trim();
    final newDesc = _descController.text.trim();

    if (newTitle.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Judul tidak boleh kosong')),
        );
      }
      return;
    }

    setState(() => _isSaving = true);
    try {
      final updatedNews = News(
        id: widget.news.id,
        title: newTitle,
        description: newDesc,
        url: widget.news.url,
        urlToImage: widget.news.urlToImage,
        publishedAt: widget.news.publishedAt,
        content: widget.news.content,
        sourceName: widget.news.sourceName,
        author: widget.news.author,
      );
      await ApiService().updateNews(updatedNews);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Berita berhasil diupdate')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal update: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Berita'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isSaving ? null : _updateNews,
              child: Text(_isSaving ? 'Menyimpan...' : 'Simpan Perubahan'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/news.dart';
import '../services/api_service.dart';
import '../widgets/network_image_with_fallback.dart';

class DetailPage extends StatefulWidget {
  final News news;
  const DetailPage({super.key, required this.news});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _isSaving = false;

  void _saveNews() async {
    setState(() => _isSaving = true);
    try {
      await ApiService().saveNews(widget.news);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Berita disimpan!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan: $e')),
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
        title: const Text('Detail Berita'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.news.urlToImage != null)
              NetworkImageWithFallback(
                url: widget.news.urlToImage!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              )
            else
              Container(
                height: 200,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 100),
              ),
            const SizedBox(height: 12),
            Text(
              widget.news.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (widget.news.sourceName != null)
              Text(
                'Sumber: ${widget.news.sourceName}',
                style: TextStyle(color: Colors.grey[700]),
              ),
            if (widget.news.author != null)
              Text(
                'Penulis: ${widget.news.author}',
                style: TextStyle(color: Colors.grey[700]),
              ),
            if (widget.news.publishedAt != null)
              Text(
                'Dipublikasi: ${widget.news.publishedAt!.toLocal()}',
                style: TextStyle(color: Colors.grey[700]),
              ),
            const SizedBox(height: 16),
            Text(
              widget.news.description ?? 'Deskripsi tidak tersedia',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            if (widget.news.content != null)
              Text(
                widget.news.content!,
                style: const TextStyle(fontSize: 16),
              ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveNews,
                icon: const Icon(Icons.save),
                label: Text(_isSaving ? 'Menyimpan...' : 'Simpan Berita'),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

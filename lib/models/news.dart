class News {
  final int? id; // untuk data tersimpan
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? content;
  final String? sourceName;
  final String? author;

  News({
    this.id,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.sourceName,
    this.author,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) : null,
      title: json['title'] ?? 'No Title',
      description: json['description'],
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'])
          : null,
      content: json['content'],
      sourceName: json['source_name'] ?? json['source']?['name'],
      author: json['author'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt?.toIso8601String(),
      'content': content,
      'source_name': sourceName,
      'author': author,
    };
  }

  // Untuk mengirim ke API save/update (tanpa id untuk save)
  Map<String, dynamic> toApiJson() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt?.toIso8601String(),
      'content': content,
      'source_name': sourceName,
      'author': author,
    };
  }
}

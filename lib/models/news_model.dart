class NewsModel {
  final String? imageUrl;
  final String title;
  final String? caption;
  // final String? content;
  // final String? author;
  // final String? publishedAt;
  final String url;

  const NewsModel({
    required this.imageUrl,
    required this.title,
    required this.caption,
    // required this.author,
    // required this.content,
    // required this.publishedAt,
    required this.url,
  });

  factory NewsModel.fromJson(json) {
    return NewsModel(
      imageUrl: json['urlToImage'],
      title: json['title'],
      caption: json['description'],
      // content: json['content'],
      // author: json['author'],
      // publishedAt: json['publishedAt'],
      url: json['url'],
    );
  }
}

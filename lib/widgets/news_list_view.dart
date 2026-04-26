import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widgets/news_item.dart';

class NewsListView extends StatelessWidget {
  const NewsListView({super.key, required this.news});

  final List<NewsModel> news;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: news.length,
      itemBuilder: (context, i) {
        return NewsItem(article: news[i]);
      },
    );
  }
}

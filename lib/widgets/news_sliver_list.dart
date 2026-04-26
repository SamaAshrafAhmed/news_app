import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widgets/news_item.dart';

class NewsSliverList extends StatelessWidget {
  const NewsSliverList({super.key, required this.news});

  final List<NewsModel> news;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(childCount: news.length, (
        context,
        i,
      ) {
        return NewsItem(article: news[i]);
      }),
    );
  }
}

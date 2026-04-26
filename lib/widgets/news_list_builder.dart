import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/news_sliver_list.dart';
import 'package:news_app/widgets/loading_widget.dart';

class NewsListBuilder extends StatefulWidget {
  final String category;
  const NewsListBuilder({super.key, required this.category});
  @override
  State<NewsListBuilder> createState() => _NewsListBuilderState();
}

class _NewsListBuilderState extends State<NewsListBuilder> {
  var future;
  @override
  void initState() {
    super.initState();
    future = NewsService(Dio()).getGeneralNews(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NewsModel>>(
      future: future,
      builder: (context, snapshot) {
        return snapshot.hasData
            ? NewsSliverList(news: snapshot.data ?? [])
            : LoadingWidget();
      },
    );
  }
}

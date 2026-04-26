import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_app_bar_title.dart';
import 'package:news_app/widgets/news_list_builder.dart';

class CategoryView extends StatelessWidget {
  final String category;
  const CategoryView({super.key, required this.category});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        // automaticallyImplyLeading: false,
        title: NewsAppBarTitle(),
      ),
      body: CustomScrollView(slivers: [NewsListBuilder(category: category)]),
    );
  }
}

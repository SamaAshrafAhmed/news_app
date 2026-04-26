import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/categories_list_view.dart';
import 'package:news_app/widgets/news_app_bar_title.dart';
import 'package:news_app/widgets/news_list_builder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  final List<CategoryModel> categories = const [
    CategoryModel(image: 'assets/images/business.avif', name: 'Business'),
    CategoryModel(
      image: 'assets/images/entertaiment.avif',
      name: 'Entertainment',
    ),
    CategoryModel(image: 'assets/images/general.avif', name: 'General'),
    CategoryModel(image: 'assets/images/health.avif', name: 'Health'),
    CategoryModel(image: 'assets/images/science.avif', name: 'Science'),
    CategoryModel(image: 'assets/images/sports.avif', name: 'Sports'),
    CategoryModel(image: 'assets/images/technology.jpeg', name: 'Technology'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: NewsAppBarTitle(),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 150,
                  child: CategoriesListView(categories: categories),
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 16)),

            NewsListBuilder(category: 'general'),
          ],
        ),
      ),
    );
  }
}

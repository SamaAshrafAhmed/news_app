import 'package:dio/dio.dart';
import 'package:news_app/models/news_model.dart';

class NewsService {
  final Dio dio;

  NewsService(this.dio);

  Future<List<NewsModel>> getGeneralNews(String category) async {
    try {
      Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=8bc4010854434a30adf1376f0d231470&category=$category',
      );
      Map<String, dynamic> jsonData = response.data;

      List articles = await jsonData["articles"];
      List<NewsModel> news = [];
      for (int i = 0; i < articles.length; i++) {
        var article = articles[i];

        news.add(NewsModel.fromJson(article));
      }
      return news;
    } on Exception catch (e) {
      print(e);
      return [];
    }
  }
}

import 'package:flutter/material.dart';
import '../model/article_model.dart';
import '../service/news_repository.dart';

class NewsProvider extends ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';
  List<ArticleModel> articles = [];

  final NewsRepository _repository = NewsRepository();

  Future<void> getNews(String category, {bool refresh = false}) async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    try {
      articles = await _repository.fetchNews(category, 1);
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}

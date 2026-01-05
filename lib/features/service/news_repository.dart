import '../../core/api/api_service.dart';
import '../../core/constants/api_constants.dart';
import '../model/article_model.dart';

class NewsRepository {
  final ApiService _apiService = ApiService();

  Future<List<ArticleModel>> fetchNews(String category, int page) async {
    final url =
        "${ApiConstants.baseUrl}/top-headlines?country=us&category="
        "$category&page=$page&pageSize=10&apiKey=${ApiConstants.apiKey}";

    final data = await _apiService.getApi(url);

    List articles = data['articles'];

    return articles.map((e) => ArticleModel.fromJson(e)).toList();
  }
}

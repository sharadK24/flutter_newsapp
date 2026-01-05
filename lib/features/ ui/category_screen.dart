import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/news_provider.dart';
import '../../../widgets/news_card.dart';
import 'article_detail_screen.dart';

class CategoryScreen extends StatefulWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<NewsProvider>().getNews(
        widget.category,
        refresh: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.toUpperCase())),
      body: Builder(
        builder: (context) {

          // 🔄 LOADING STATE
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ❌ ERROR STATE
          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Text(
                provider.errorMessage,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          // 📭 EMPTY STATE
          if (provider.articles.isEmpty) {
            return const Center(
              child: Text("No news available"),
            );
          }

          // ✅ SUCCESS STATE
          return ListView.builder(
            itemCount: provider.articles.length,
            itemBuilder: (_, index) {
              return NewsCard(
                article: provider.articles[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ArticleDetailScreen(
                        article: provider.articles[index],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

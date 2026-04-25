import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/news_list_view.dart';

class NewsListViewBuilder extends StatefulWidget {

  const NewsListViewBuilder({super.key, required this.category});

  final String category;

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}


/////////////////////recive data from api and show in list view///////////////// method call
class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  List<ArticleModel> articles = []; // list of article model

  bool isLoading = true; // to show loading indicator while fetching data
  void initState() {
    //first function call when widget is created
    super.initState();
    getGenralNews(); // then is used to wait for the future to complete
  }

  // this step because init state is not async so we create another function
  Future<void> getGenralNews() async {
    articles = await NewsService(Dio()).getNews(category: widget.category);// pass category to fetch news
    // to rebuild the widget after data is fetched
    isLoading = false;
    setState(() {
      // to rebuild the widget after data is fetched
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: CircularProgressIndicator()),
          )
        : articles.isNotEmpty
        ? NewsListView(articles: articles)
        : const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text("No News Found")),
          );
  }
}

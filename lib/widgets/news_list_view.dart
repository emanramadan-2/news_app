
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/news_tile.dart';

//////////////////////recive data from api and show in list view///////////////// method call
class NewsListView extends StatelessWidget {
  final List<ArticleModel> articles; // list of article model
  
 NewsListView ({super.key , required this.articles});
  
 
  @override
  Widget build(BuildContext context) {

        return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: NewsTile(articleModel: articles[index]),
                );
              },
              childCount: articles.length, // number of items in the list
            ),
          );
  }
}

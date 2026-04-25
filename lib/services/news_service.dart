import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsService {
  final Dio dio; // Dio instance for making HTTP requests object

  NewsService(this.dio);

  // Future<Response> fetchTopHeadlines() async { ////
  //  Response   response = await dio.get(
  //       'https://newsapi.org/v2/top-headlines?country=us&apiKey=f50dfda7de5440f4ab9df8fdbfe30a30');
  //   return response;
    
  // }


   Future<List<ArticleModel>> getNews({required String category}) async {
    var response = await dio.get('https://newsapi.org/v2/top-headlines?country=us&apiKey=f50dfda7de5440f4ab9df8fdbfe30a30&category=$category');
    Map<String, dynamic> jsonData = response.data;
   
   List<dynamic> articles = jsonData['articles'];

   
   List<ArticleModel> articllist = [];
    
   for( var article in  articles){  // map to object
ArticleModel articleModel=ArticleModel( //convert json to object list of article model
  image: article['urlToImage'],
   title: article['title'],
    subtitle: article['description']);

   articllist.add(articleModel);

   }

    return articllist;
  }
}
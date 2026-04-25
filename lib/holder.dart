// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:news_app/models/article_model.dart';
// import 'package:news_app/services/news_service.dart';
// import 'package:news_app/widgets/news_tile.dart';

// class NewsListView extends StatefulWidget {
//   const NewsListView({super.key});

//   @override
//   State<NewsListView> createState() => _NewsListViewState();
// }

// //////////////////////recive data from api and show in list view///////////////// method call
// class _NewsListViewState extends State<NewsListView> {
//   List<ArticleModel> articles = []; // list of article model
 
//   bool isLoading = true; // to show loading indicator while fetching data
//   void initState() {
//     //first function call when widget is created
//     super.initState();
//     getGenralNews(); // then is used to wait for the future to complete
//   }

//   // this step because init state is not async so we create another function
//   Future<void> getGenralNews() async {
//     articles = await NewsService(Dio()).getNews();
//     // to rebuild the widget after data is fetched
//     isLoading = false;
//     setState(() {
//       // to rebuild the widget after data is fetched
//     });
//   }

//   // @override
//   //   void dispose() {
//   //     super.dispose();
//   //   }

//   @override
//   Widget build(BuildContext context) {
//     return isLoading
//         ? const SliverFillRemaining(
//             hasScrollBody: false,
//             child: Center(child: CircularProgressIndicator()),
//           )
//         : SliverList(
//             delegate: SliverChildBuilderDelegate(
//               (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 22),
//                   child: NewsTile(articleModel: articles[index]),
//                 );
//               },
//               childCount: articles.length, // number of items in the list
//             ),
//           );
//   }
// }

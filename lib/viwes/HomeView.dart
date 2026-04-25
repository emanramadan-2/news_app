
import 'package:flutter/material.dart';

import 'package:news_app/widgets/CategoriesListView.dart';

import 'package:news_app/widgets/news_list_view_builder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  // This widget is the root of your application............
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('News', style: TextStyle(fontSize: 25, color: Colors.black)),
            Text('Cloud', style: TextStyle(fontSize: 25, color: Colors.orange)),

            Icon(Icons.cloud, color: Colors.orange, size: 30),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),

        child: CustomScrollView(
          /////////////
          physics:
              BouncingScrollPhysics(), // but this is not best solution beacuse it upload all itemes once and cause a load
          slivers: [
            SliverToBoxAdapter(child: CatagoriesListView()),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
            NewsListViewBuilder(
              category: 'general',
            ),
          ],
        ),

        // child: Column(children: [
        //   const  CatagoriesListView (),
        //   SizedBox(height: 32,),
        //   const Expanded(child: NewsListView())

        // ],),
      ),
    );
  }
}


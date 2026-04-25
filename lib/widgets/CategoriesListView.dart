
import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/imageSectionsWidget.dart';

class CatagoriesListView extends StatelessWidget {
  const CatagoriesListView({
    super.key,
  });
  final List<CategoryModel> categories = const [
    CategoryModel(imageAssetUrl: 'assets/business.avif' , categoryName: 'Business'),
    CategoryModel(imageAssetUrl: 'assets/technology.jpeg' , categoryName: 'Technology'),
    CategoryModel(imageAssetUrl: 'assets/health.avif' , categoryName: 'Health'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
     height:100,
      child: ListView.builder(
         scrollDirection: Axis.horizontal,// to make it horizontal
         
        itemCount:categories.length,
        itemBuilder: (context, index) {
      return  Imagesectionswidget(
        category: categories[index],
      );
      
        }
      ),
    );
  }
}

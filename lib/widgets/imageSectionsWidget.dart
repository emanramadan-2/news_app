import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/viwes/category_view.dart';

class Imagesectionswidget extends  StatelessWidget {
  const Imagesectionswidget ({super.key ,required this.category});
  
final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(/////////// to make image clickable
      onTap: (){
        Navigator.of(context).push(MaterialPageRoute(builder: (context){///// to navigate to category view
          return CategoryView(
            category: category.categoryName.toLowerCase(),
          );
       }, ),);
      },
      child: Padding(
         padding: const EdgeInsets.only(right: 12.0, ),
        child: Container(
        height:100,
        width: 180,
        decoration: BoxDecoration(      
        borderRadius: BorderRadius.circular(8),
        // color: Colors.white,
        image: DecorationImage(   
          image:AssetImage(category.imageAssetUrl),
          fit: BoxFit.fill
        
        )
        ),
        child: Center(child: Text(category.categoryName , style: TextStyle(fontSize: 16, color: Colors.white),)),
        ),
      ),
    );
  }
}
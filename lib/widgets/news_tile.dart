import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class NewsTile extends StatelessWidget {
  const NewsTile ({super.key, required this.articleModel});
final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    return Column(
mainAxisSize: MainAxisSize.min,
children: [
  ClipRRect( // to make the image rounded ''borderRadius''
    borderRadius: BorderRadius.circular(6),
    child: Image.network(
      articleModel.image?? '',  ///////////image from api
    width: double.infinity,
    height: 200,
     fit: BoxFit.cover,
    ) 
  ),
  const SizedBox(height: 12,),
  Text(articleModel.title?? '', maxLines: 2  ,
   overflow: TextOverflow.ellipsis,// to make the text in one line with ... at the end
    style: TextStyle(
    color: Colors.black87,
    fontSize: 20,
    fontWeight: FontWeight.w500
  ),),
  const SizedBox(height: 8,),
  Text(articleModel.subtitle?? '' , maxLines: 2  , overflow: TextOverflow.ellipsis, style: TextStyle(
    color: Color.fromARGB(255, 124, 124, 124),
    fontSize: 16,
    
  ),),
],


    );
  }
}
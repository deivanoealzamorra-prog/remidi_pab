import 'package:flutter/material.dart';

import '../models/article_model.dart';



class NewsCard extends StatelessWidget{


final Article article;


const NewsCard({

super.key,

required this.article

});



@override
Widget build(BuildContext context){


return Card(

margin:
const EdgeInsets.all(10),


child:Column(

children:[



Image.network(

article.image,

height:180,

width:double.infinity,

fit:BoxFit.cover,

),



Padding(

padding:
const EdgeInsets.all(10),


child:Text(

article.title,

style:
const TextStyle(

fontSize:18,

fontWeight:FontWeight.bold

),

),


)



],

),

);


}



}
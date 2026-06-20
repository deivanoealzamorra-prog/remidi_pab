import 'package:flutter/material.dart';

import '../models/article_model.dart';

import '../services/firebase_service.dart';



class DetailScreen extends StatefulWidget{


final Article article;


const DetailScreen({

super.key,

required this.article

});



@override
State<DetailScreen> createState()=>_DetailScreenState();


}



class _DetailScreenState extends State<DetailScreen>{


bool favorite=false;


FirebaseService service =
FirebaseService();




void saveFavorite() async{


await service.addFavorite(

widget.article.id,

widget.article.title

);


setState((){

favorite=true;

});


}



@override
Widget build(BuildContext context){


return Scaffold(


appBar:AppBar(


title:
const Text("Detail Artikel"),



actions:[


IconButton(

onPressed:saveFavorite,


icon:Icon(

favorite

?

Icons.favorite

:

Icons.favorite_border,


color:

favorite

?

Colors.red

:

null


)


)

]


),



body:

SingleChildScrollView(


padding:
const EdgeInsets.all(15),


child:Column(



crossAxisAlignment:

CrossAxisAlignment.start,


children:[



Image.network(

widget.article.image,

height:250,

width:double.infinity,

fit:BoxFit.cover,

),



const SizedBox(height:20),



Text(

widget.article.title,


style:

const TextStyle(

fontSize:24,

fontWeight:FontWeight.bold

),

),



const SizedBox(height:10),



Text(

"Publisher : ${widget.article.newsSite}",

),



const SizedBox(height:20),



Text(

widget.article.summary,

style:
const TextStyle(

fontSize:16

),

)



],


)

),



);


}


}
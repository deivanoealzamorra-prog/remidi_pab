import 'package:flutter/material.dart';

import '../services/firebase_service.dart';



class FavoriteScreen extends StatelessWidget{


const FavoriteScreen({super.key});



@override
Widget build(BuildContext context){


FirebaseService service =
FirebaseService();



return Scaffold(


appBar:AppBar(

title:
const Text("Favorite")

),



body:

StreamBuilder(


stream:

service.favorites(),



builder:(context,snapshot){



if(!snapshot.hasData){

return const Center(

child:CircularProgressIndicator()

);

}



var data =
snapshot.data!.docs;



return ListView.builder(



itemCount:data.length,



itemBuilder:(context,index){



return Card(


child:ListTile(



leading:

const Icon(Icons.article),



title:

Text(

data[index]['title']

),


),


);



}


);



}


)


);


}



}
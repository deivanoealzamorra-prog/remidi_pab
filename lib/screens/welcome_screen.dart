import 'package:flutter/material.dart';

import 'home_screen.dart';



class WelcomeScreen extends StatelessWidget{


const WelcomeScreen({super.key});



@override
Widget build(BuildContext context){


return Scaffold(


body:Center(

child:Column(

mainAxisAlignment:
MainAxisAlignment.center,


children:[



Image.network(

"https://cdn-icons-png.flaticon.com/512/4712/4712109.png",

height:150,

),



const SizedBox(height:20),



const Text(

"Welcome to SpaceNews Core Application",

textAlign:TextAlign.center,

style:TextStyle(

fontSize:22,

fontWeight:FontWeight.bold

),

),



ElevatedButton(

onPressed:(){


Navigator.pushReplacement(

context,

MaterialPageRoute(

builder:(_)=>const HomeScreen()

));


},


child:
const Text("Mulai")

)



],

),

),


);


}


}
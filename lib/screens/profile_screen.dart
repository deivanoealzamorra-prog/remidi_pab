import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:shared_preferences/shared_preferences.dart';


import 'login_screen.dart';



class ProfileScreen extends StatelessWidget{


const ProfileScreen({super.key});



void logout(BuildContext context) async{


await FirebaseAuth.instance.signOut();



final prefs =

await SharedPreferences.getInstance();



await prefs.clear();



Navigator.pushAndRemoveUntil(


context,


MaterialPageRoute(

builder:(_)=>

const LoginScreen()

),


(route)=>false


);



}




@override
Widget build(BuildContext context){


final user =
FirebaseAuth.instance.currentUser;



return Scaffold(



appBar:AppBar(

title:
const Text("Profile")

),



body:

Center(


child:Column(


mainAxisAlignment:

MainAxisAlignment.center,


children:[



const CircleAvatar(

radius:50,

child:

Icon(

Icons.person,

size:50

),

),



const SizedBox(height:20),



Text(

user?.email ?? "User",

style:

const TextStyle(

fontSize:20,

fontWeight:FontWeight.bold

),

),



const SizedBox(height:20),



ElevatedButton(



onPressed:(){

logout(context);

},



child:

const Text("Log Out")

)



],


),


),



);


}



}
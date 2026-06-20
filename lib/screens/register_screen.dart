import 'package:flutter/material.dart';

import '../services/firebase_service.dart';

import 'login_screen.dart';


class RegisterScreen extends StatefulWidget{

const RegisterScreen({super.key});


@override
State<RegisterScreen> createState()=>_RegisterScreenState();

}



class _RegisterScreenState extends State<RegisterScreen>{


TextEditingController email =
TextEditingController();


TextEditingController password =
TextEditingController();



FirebaseService service =
FirebaseService();



void register() async{


try{


await service.register(

email.text,

password.text

);



Navigator.pushReplacement(

context,

MaterialPageRoute(

builder:(_)=>const LoginScreen()

));


}

catch(e){


ScaffoldMessenger.of(context)

.showSnackBar(

SnackBar(

content:Text(e.toString())

)

);

}



}



@override
Widget build(BuildContext context){


return Scaffold(

appBar:AppBar(
title:const Text("Daftar")
),


body:Padding(

padding:const EdgeInsets.all(25),

child:Column(

mainAxisAlignment:MainAxisAlignment.center,

children:[



TextField(

controller:email,

decoration:
const InputDecoration(
labelText:"Email"
),

),



TextField(

controller:password,

obscureText:true,

decoration:
const InputDecoration(
labelText:"Password"
),

),



const SizedBox(height:20),



ElevatedButton(

onPressed:register,

child:
const Text("Daftar")

)

],

),

),

);


}


}
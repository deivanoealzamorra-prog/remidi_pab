import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';



class ForgotPassword extends StatefulWidget{


const ForgotPassword({super.key});


@override
State<ForgotPassword> createState()=>_ForgotPasswordState();


}



class _ForgotPasswordState extends State<ForgotPassword>{



TextEditingController email =
TextEditingController();



void sendEmail() async{


await FirebaseAuth.instance

.sendPasswordResetEmail(

email:email.text

);



ScaffoldMessenger.of(context)

.showSnackBar(

const SnackBar(

content:Text(
"Email reset password dikirim"
)

)

);


}



@override
Widget build(BuildContext context){


return Scaffold(


appBar:AppBar(
title:
const Text("Forgot Password")
),


body:Padding(

padding:
const EdgeInsets.all(25),


child:Column(

children:[



TextField(

controller:email,

decoration:
const InputDecoration(

labelText:"Email"

),

),


const SizedBox(height:20),



ElevatedButton(

onPressed:sendEmail,

child:
const Text("Send to email")

)


],

),

),

);


}


}
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/firebase_service.dart';

import 'register_screen.dart';
import 'forgot_password.dart';
import 'home_screen.dart';



class LoginScreen extends StatefulWidget{


const LoginScreen({super.key});


@override
State<LoginScreen> createState()=>_LoginScreenState();


}



class _LoginScreenState extends State<LoginScreen>{



TextEditingController email =
TextEditingController();


TextEditingController password =
TextEditingController();



FirebaseService service =
FirebaseService();




void login() async{


try{


await service.login(

email.text,

password.text

);



final prefs =
await SharedPreferences.getInstance();


prefs.setBool("login",true);



Navigator.pushReplacement(

context,

MaterialPageRoute(

builder:(_)=>const HomeScreen()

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


body:Padding(

padding:const EdgeInsets.all(25),

child:Column(

mainAxisAlignment:MainAxisAlignment.center,

children:[



const Icon(Icons.public,size:80),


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



ElevatedButton(

onPressed:login,

child:
const Text("Login")

),



TextButton(

onPressed:(){

Navigator.push(

context,

MaterialPageRoute(

builder:(_)=>const ForgotPassword()

));

},

child:
const Text("Forgot Password?")

),



TextButton(

onPressed:(){

Navigator.push(

context,

MaterialPageRoute(

builder:(_)=>const RegisterScreen()

));

},

child:
const Text("Belum punya akun? Daftar")

)


],

),

),


);


}


}
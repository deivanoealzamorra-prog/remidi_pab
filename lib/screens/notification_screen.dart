import 'package:flutter/material.dart';



class NotificationScreen extends StatelessWidget{


const NotificationScreen({super.key});



@override
Widget build(BuildContext context){


return Scaffold(


appBar:AppBar(

title:
const Text("Notification")

),



body:

ListView(


children:[


ListTile(

leading:
const Icon(Icons.notifications),

title:
const Text(

"Berita terbaru tersedia"

),

subtitle:
const Text(

"SpaceNews update"

),

),



ListTile(

leading:
const Icon(Icons.notifications),

title:
const Text(

"Artikel baru ditambahkan"

),

)


],


),


);


}



}
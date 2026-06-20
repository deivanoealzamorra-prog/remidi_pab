import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';



class FirebaseService{


final auth = FirebaseAuth.instance;


final firestore =
FirebaseFirestore.instance;



Future register(
String email,
String password
) async{


await auth.createUserWithEmailAndPassword(

email: email,

password: password

);


}



Future login(
String email,
String password
) async{


await auth.signInWithEmailAndPassword(

email:email,

password:password

);


}




Future logout() async{


await auth.signOut();


}



Future addFavorite(
int id,
String title

) async{


await firestore
.collection("favorites")
.doc(id.toString())
.set({

"id":id,

"title":title,

});


}




Stream<QuerySnapshot> favorites(){


return firestore
.collection("favorites")
.snapshots();


}



}
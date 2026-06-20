import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/article_model.dart';


class ApiService{


static const url =
"https://api.spaceflightnewsapi.net/v4/articles/?limit=20";



Future<List<Article>> getArticles() async{


final response =
await http.get(Uri.parse(url));


if(response.statusCode==200){


final data=json.decode(response.body);


List results=data['results'];


return results
.map((e)=>Article.fromJson(e))
.toList();


}

else{

throw Exception("Gagal mengambil berita");

}


}



}
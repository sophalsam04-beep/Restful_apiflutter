import 'dart:convert';

import 'package:http/http.dart' as http;

// Model Class
class Post {
    final int id;
    final String title;
    final String body;

    // constructor
      Post({required this.id, required this.title, required this.body});

          factory Post.fromJson(Map<String,dynamic> json){
              return Post(
                  id: json['id'],
                  title: json['title'],
                  body: json['body'],
              );


          }


}

    // future fetchPostType

  Future<List<Post>> fetchPostTypes()async{
      final respone = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

          // staus code
      if(respone.statusCode == 200){
          final List data = jsonDecode(respone.body);

          return data.map((json)=> Post.fromJson(json)).toList();
      }else{
          throw Exception("fail to load the post\n");
      }

  }
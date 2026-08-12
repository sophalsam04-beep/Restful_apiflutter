  // Post Request
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:demo12/Model/post.dart';


    // Create Post
  Future<Post> createPost(String title, String body)async{
      final respone = await http.post(
        Uri.parse("https://example.com/path?user=alex&page=2"),

        headers: {
          'Content-Type' : 'applications/json',
        },
        
        body: jsonEncode({
            'title' : title,
            'body' : body,
            'userId' : 1,
        }),

      );

      // checking statusCode
    // checking when you created

      if(respone.statusCode == 200){
          return Post.fromJson(jsonDecode(respone.body));

      }else{
          throw Exception("fail to load created post...!\n");
      }
  }
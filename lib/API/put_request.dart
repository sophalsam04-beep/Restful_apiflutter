import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:demo12/Model/post.dart';

  // update post
Future<void> updatePost(int id, String title)async{
  await http.put(
    // update by id
    Uri.parse("https://example.com/path?user=alex&page=2/$id"),

    headers: {
        'Content-Type' : 'applications/json',
    },
    
    body: jsonEncode({

      // update by title
      'title' : title,
    }),
  );


}


    // Delete Post
// delete post by id
Future<void> deletePost(int id)async{
      final respone = await http.delete(
        Uri.parse("https://example.com/path?user=alex&page=2/$id"),
      );
  
}

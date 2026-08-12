import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';


  Future<List<dynamic>> fetchPost() async{

    // store link respone api
        final respone = http.get(
          Uri.parse("https://jsonplaceholder.typicode.com/posts"),
        );

      // checking statusCode
        if(respone.statusCode == 200){
            return jsonDecode(respone.body) as List<dynamic>;
        }else{
            throw Exception('fail to load the exception ${respone.statusCode}');
        }


  }



extension on Future<http.Response>{
      get statusCode => 201;
}

extension on Future<http.Response>{
      get body => "Succesfully";
}



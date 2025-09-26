import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/postsModel.dart';

class ApiService {

  Future<List<Posts>> getPost() async{

    try {
      final url = Uri.parse('http://10.0.2.2:8000/api/posts');
      var response =await http.get(url);
      if(response.statusCode ==200 || response.statusCode ==201){
        List<dynamic> jsonList =jsonDecode(response.body);
        List<Posts> postList =jsonList.map((json)=>Posts.fromJson(json)).toList();
        print("data are $jsonList");
        return postList;
      }
      return [];
    }
    catch(e){
      throw Exception('error at :$e');
    }
  }



  Future<bool> addPost(Posts post) async{

    try {
      final url = Uri.parse('http://10.0.2.2:8000/api/posts');
      var response =await http.post(url,
        headers: {
        'Content-Type':"application/json",
        },
        body: jsonEncode(post.toJson())
      );
      if(response.statusCode ==200 || response.statusCode ==201){
        return true;
      }
      return false;
    }
    catch(e){
      throw Exception('error at :$e');
    }
  }

  Future<bool> apiDeleteItem(id) async{
    try{
      var url =Uri.parse('http://10.0.2.2:8000/api/posts/$id');
      final response =await http.delete(url);
      if(response.statusCode ==200 || response.statusCode ==204) {
        return true;
      }
      else{
        return false;
      }
    } catch(e){
      throw Exception(' Error at : $e');
    }
  }


  Future<Posts> getItmeOne(id) async{
    try{
      var url =   Uri.parse('http://10.0.2.2:8000/api/posts/$id');
      final response =await http.get(url);

      if(response.statusCode ==200){
        Map<String,dynamic >json= jsonDecode(response.body);
        return Posts.fromJson(json);
      }
      else{
        throw Exception('error to get data');
      }
    } catch(e){
      throw Exception('Fail eror at : $e');
    } finally{}
  }


  Future<bool> updateItem(data,id) async{
    try{
      var url =   Uri.parse('http://10.0.2.2:8000/api/posts/$id');
      final response =await http.put(
          url,
          headers: {
            'Content-Type':"application/json",
          },
          body: jsonEncode(data.toJson())
      );

      if(response.statusCode ==200){
        return true;
      }
      else{
        throw Exception('error to edit data');
      }
    } catch(e){
      throw Exception('Fail eror at : $e');
    } finally{}
  }

}


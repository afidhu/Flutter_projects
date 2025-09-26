import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:posts_project/models/postsModel.dart';

class ApiPosts {
  Future<List<Posts>> getPosts() async {
    final url = Uri.parse('http://10.0.2.2:8000/api/posts');

    var response = await http.get(url);
    if (response.statusCode == 200) {
      // Explicitly cast to List<dynamic>
      final List<dynamic> jsonData = jsonDecode(response.body);

      // Convert each map to Posts
      List<Posts> postList = jsonData
          .map((json) => Posts.fromJson(json))
          .toList();

      return postList;
    } else {
      throw Exception('fail to get post, error at :${response.statusCode}');
    }
  }

  /// post data
  Future <dynamic> addPost(Posts post) async{
    final url =Uri.parse('http://10.0.2.2:8000/api/posts');
    var response = await http.post(
        url,
      headers: {
          'content-Type':'application/json'
      },
      body: jsonEncode(post.toJson())
    );
    if(response.statusCode ==200 || response.statusCode ==201){
      return response.statusCode;
    }
    return response.statusCode;
    
  }

Future<Posts>  getSinglePost(int id) async{
    final url = Uri.parse('http://10.0.2.2:8000/api/posts/${id}/');
    var response =await http.get(url);
    if(response.statusCode == 200 || response.statusCode ==201){
      Map<String,dynamic>  jsondata =jsonDecode(response.body);
      Posts post =Posts.fromJson(jsondata);
      return post;
    }
    else{
      throw Exception('erro toget data');
    }
}

Future <bool> updatePost(Posts post,int id) async{
    final url = Uri.parse('http://10.0.2.2:8000/api/posts/${id}/');

    var response = await http.put(
        url,
      headers: {
          'content-Type':'application/json',
      },
      body: jsonEncode(post.toJson())
    );

    if(response.statusCode == 200){
      return true;
    }
    else{
      return false;
    }
  }

  Future <bool> deletePost(var id) async{
    final url = Uri.parse('http://10.0.2.2:8000/api/posts/${id}/');
    var response =await http.delete(url);

    if(response.statusCode ==200 || response.statusCode == 204){
      return true;
    }
    else{
      return false;
    }
  }

}

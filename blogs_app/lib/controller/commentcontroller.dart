import 'dart:convert';

import 'package:blogs_app/model/commentmodel.dart';
import 'package:blogs_app/serviceApi/allApiUrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' ;
import 'package:http/http.dart' as http;

class CommentController extends GetxController{


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // getAllComment();
  }
  TextEditingController controllerComment =TextEditingController();
  var comments =<Comments>[].obs;
  // var postId =''.obs;
  RxBool isCommented =false.obs;
  RxBool isloadig =false.obs;
 Future<bool> makeComment(id) async {
   // postId.value =id;
   try{
     Comments  comment =Comments(
       post_id: id,
       user_id: '1',
       comment: controllerComment.text

     );
   isCommented.value = true;
   final url = Uri.parse(ApiUrls.comments);
   var response = await http.post(url,
       headers: {
         'Content-Type': 'application/json'
       },
       body: jsonEncode(comment.toJson())
   );

   if (response.statusCode == 200 || response.statusCode == 201) {
     controllerComment.clear();
     print('data are : ${response.body}');
     Get.back();
     return true;
   }
   else {
     print('fail');
     return false;
   }

   } catch(e){
     throw Exception('error at $e');
   }finally{}
  }




  Future<List<Comments>> getAllComment(postId) async {
    isloadig.value=true;
    try {

      final url = Uri.parse('${ApiUrls.comments}/$postId');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        isloadig.value =false;
        var jsonMappdata = jsonDecode(response.body);
        var jsonList = jsonMappdata['comments'] as List;
        var commentList = jsonList
            .map((json) => Comments.fromJson(json))
            .toList();
        comments.assignAll(commentList);
        return commentList;
      }
      else {
        print('bo data xxxxxx:');
        return [];
      }
    } catch (e) {
      throw Exception('errror ro get data at : $e');
    } finally {
      isloadig.value =false;
    }
  }
}
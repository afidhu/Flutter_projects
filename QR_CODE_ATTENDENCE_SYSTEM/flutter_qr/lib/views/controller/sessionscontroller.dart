import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_qr/views/ApiProvider/AllApi.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../model/sessionModel.dart';

class SessionsController extends GetxController{
  TextEditingController controllerMinute=TextEditingController();

  var SessionsData =Sessions().obs;
  var SessionsId =0.obs;
  Future<Sessions>  CreateSession(int timetableId) async{
    try{
      int expiredtime = int.tryParse(controllerMinute.text) ?? 0;
      Sessions  session =Sessions(
        expiredTime:expiredtime,
        timetableId:timetableId,
      );

      final url = Uri.parse(ApiUrls.sessionCreate);
      var response = await http.post(url,
        headers:{'Content-Type': 'application/json'},
        body: jsonEncode(session.toJson())
      );
      if(response.statusCode ==200 || response.statusCode ==201){
        print("data are ${response.body}");

        var jsondata =jsonDecode(response.body);
        var jsonObject =jsondata['data'];
       var  sessionData =Sessions.fromJson(jsonObject);
       print(('session id is ${sessionData.sessionId}'));
        SessionsId.value =sessionData.sessionId!;
        return sessionData;
      }else{
        print('fail to post data erorr at ${response.body}');
        return session;
      }

    } catch(e){
      throw Exception('error at : $e');
    } finally{}
  }

}
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';


class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {

  String? eror='';
  bool isLoading =false;
  List? MyData;
  Map? MyMap;

  Future getData() async{
    isLoading=true;
    final url =Uri.parse('https://dummyjson.com/users?limit=50');
    var response =await http.get(url);

    if(response.statusCode ==200 || response.statusCode ==201){
      setState(() {
        MyMap =json.decode(response.body);
        MyData =MyMap?['users'];
        isLoading=false;
      });
    }
    else{
      setState(() {
        eror ='error at :${response.statusCode}';
        isLoading=true;
        MyData=[];
      });
    }

    print(eror);
    print("data are :$MyData");
  }

  @override
  void initState(){
    super.initState();
    getData();
  }




  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount:  MyData?.length !=null? MyData?.length :1,
        itemBuilder:(context,index){
          var data =MyData?[index];
          return  Center(
            child:isLoading? CircularProgressIndicator():
            MyData!=null?
            ListTile(
              leading: CircleAvatar(
                radius: 20,
                child: Image.network(data['image']),
              ),
              title: Text(data['firstName']),
              subtitle: Text(data['company']?['address']?['city']),
            ) : Text('No data'),

          );

        }
    );
  }
}





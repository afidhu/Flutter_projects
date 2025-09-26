import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

import '../modal/users.dart';


class MyHomeScreen2 extends StatefulWidget {
  const MyHomeScreen2({super.key});

  @override
  State<MyHomeScreen2> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen2> {

  String? eror='';
  bool isLoading =false;
  List <Users> MyData=[];
  Map? MyMap;

  Future getData() async{
    isLoading=true;
    final url =Uri.parse('https://dummyjson.com/users?limit=50');
    var response =await http.get(url);

  if(response.statusCode ==200 || response.statusCode ==201){
    final decoded = json.decode(response.body);
    final List<dynamic> usersJson = decoded['users'];

    setState(() {
      MyMap =json.decode(response.body);
      MyData = usersJson.map((json) => Users.fromJson(json)).toList();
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
      itemCount: MyData.length ,
        itemBuilder:(context,index){
        var data =MyData[index];
        return  Center(
          child:isLoading? CircularProgressIndicator():
          MyData!=[]?
          ListTile(
            leading: CircleAvatar(
              radius: 20,
              child: Image.network(data.image?? ''),
            ),
            title: Text(data.firstName?? ''),
            subtitle: Text('${data.age}'),
          ) : Text('No data'),

        );

        }
    );
  }
}





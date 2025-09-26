import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class HomeScreenS extends StatefulWidget {
  const HomeScreenS({super.key});

  @override
  State<HomeScreenS> createState() => _HomeScreenSState();
}

class _HomeScreenSState extends State<HomeScreenS> {

  /////////HERE LOGIC FOR API
  String myErorr = '';
    List? myData;
    Map? myMap;
  bool isLoading=true;

Future fetchData() async{
  isLoading=true;

  // var url = Uri.parse('https://fakestoreapi.com/products/');
  final url =Uri.parse('https://dummyjson.com/products');
  var response = await http.get(url);
  await Future.delayed(const Duration(seconds: 2));
 if(response.statusCode ==200){
   setState(() {
     // myData =json.decode(response.body);
     myMap =json.decode(response.body);
     myData =myMap?['products'];
     isLoading=false;
   });
 }
 else{
   setState(() {
     myErorr ="Error at: ${response.statusCode}";
     isLoading=true;
     myData=[];
   });
 }
// print(myData);
print('error at : $myErorr');
}


@override
void initState(){
  super.initState();
  fetchData();
}

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: BouncingScrollPhysics(),
      itemCount: myData ==null ? 1 : myData?.length,
        itemBuilder: (context,index){
        var data = myData?[index];
        return Center(
          // heightFactor: 10.2,
          child: isLoading? CircularProgressIndicator()
              : ListTile(
            leading: CircleAvatar(
              radius: 20,
              // child: Image.network(data['image']),
              child: Text('${index+1}'),
            ),
            title: Text(data['title']),
            subtitle: Text(' ${data['price']}'),

          ),
        );
        }
    );
  }
}

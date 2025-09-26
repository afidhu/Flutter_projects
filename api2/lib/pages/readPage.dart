import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'editpage.dart';


class ReadPage extends StatefulWidget {
  const ReadPage({super.key});

  @override
  State<ReadPage> createState() => _ReadPageState();
}

class _ReadPageState extends State<ReadPage> {

  String error ='';
  bool isLoading =true;

  List myData =[];
  Future getData()async{
    final url = Uri.parse('http://10.0.2.2:8000/api/posts');
    var response =await http.get(url);

    if(response.statusCode ==200) {
      setState(() {
        myData =jsonDecode(response.body);
      });
    }
    // print('data are :$myData');
  }


  //////////////delete data

  Future deleteData(int id)async{
    final  url = Uri.parse('http://10.0.2.2:8000/api/posts/$id');
    var response = await http.delete(url);
    
    if(response.statusCode ==200){
      final remainData =myData.where((element)=>element['id']!= id).toList();
      setState(() {
        myData=remainData;
      });
    }
    else{
      print('error at :${response.statusCode}');
    }
  }


  @override
  void initState(){
    super.initState();
    getData();
  }


  void navigateToeditData(int id){
    // Navigator.push(context,
    //     MaterialPageRoute(builder: (context)=> EditPage(postId: id),
    //     )
    // );

    Navigator.push(context,
      MaterialPageRoute(builder: (context)=> EditPage(postId: id),
      )
    ).then((value) => getData());

  }


  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: myData.length,
          itemBuilder: (context, int index){
            var data =myData[index];
            return ListTile(
              leading: CircleAvatar(
                radius: 20,
                child: Text('${data['id']}'),
              ),
              title: Text(data['title']),
              subtitle: Text(data['price']),
              trailing: PopupMenuButton(
                onSelected:(value) {
                if(value =='edit'){
                  navigateToeditData(data['id']);
                 }
                else if(value == 'delete'){
                  deleteData(data['id']);
                }
                },
                  itemBuilder: (context){
                    return[
                      PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit'),
                    ),
                      PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                      )
                    ];
                  }
              ),
            );
          }
      ),
    );
  }
}

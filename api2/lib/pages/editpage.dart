import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class EditPage extends StatefulWidget {
  
  final int postId;
  const EditPage({super.key, required this.postId});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {

  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerPrice =TextEditingController();
  TextEditingController controllerContent =TextEditingController();

  String title='';

  Map? postDetail;

  Future editData() async{
    final url =Uri.parse('http://10.0.2.2:8000/api/posts/${widget.postId}');
    var response =await http.get(url);
    if(response.statusCode ==200){
      setState(() {
        postDetail=jsonDecode(response.body);
        controllerTitle.text =postDetail?['title'];
        controllerPrice.text =postDetail?['price'];
        controllerContent.text =postDetail?['content'];
      });
    }
    print('my data are:$postDetail');
  }


  Future _editData()async{
    String title =controllerTitle.text;
    String price =controllerPrice.text;
    String content =controllerContent.text;

    final bodyData={
      'title':title,
      'price':price,
      'content':content
    };
    final url = Uri.parse('http://10.0.2.2:8000/api/posts/${widget.postId}');
    var response =await http.put(url,
      headers: {
      'content-Type':'application/json',
      },
      body:jsonEncode(bodyData)
    );

    if(response.statusCode ==200){
      showSuccessMessage('success Updated');
     Navigator.pop(context);
    }
    else{
      showErrorMessage('error to apudate ate :${response.statusCode}');
    }
  }

  @override
  void initState(){
    super.initState();
    editData();
  }

void showSuccessMessage(String smg){
    var message =SnackBar(
        content: Text(smg, style: TextStyle(color: Colors.green),)
    );
    ScaffoldMessenger.of(context).showSnackBar(message);
}

void showErrorMessage(smg){
    final message =SnackBar(content: Text(smg, style: TextStyle(color: Colors.red),));
    ScaffoldMessenger.of(context).showSnackBar(message);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Edit data'),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 70,
              child: TextField(
                controller:controllerTitle ,
                decoration:  InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(
              height: 70,
              child: TextField(
                controller:controllerPrice ,
                decoration:  InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(
              height: 70,
              child: TextField(
                controller:controllerContent,
                decoration:  InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed:_editData,
              child:  Text('Edit'),
      ),
    );
  }
}

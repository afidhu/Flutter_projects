import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;



class AddScreen extends StatefulWidget {

  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<AddScreen> {

  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerPrice =TextEditingController();
  TextEditingController controllerContent =TextEditingController();


  Future _addItems() async{
    try{
    final body={
      'title':controllerTitle.text,
      'price':controllerPrice.text,
      'content':controllerContent.text,
    };
    
    final url =Uri.parse("http://192.168.1.2:8000/api/posts");
    var response =await http.post(
        url,
      headers: {
          'content-Type':'application/json',
      },
        body: jsonEncode(body),
    );
    print(response.body);

    if(response.statusCode ==200 || response.statusCode ==201){
      _showSuccessMessage('Success full added');
      setState(() {
        controllerTitle.text='';
        controllerPrice.text='';
        controllerContent.text='';
      });
    }else{
      _showErrorMessage('Fail TO add');
    }
    }
    catch(err){
      _showErrorMessage('internal error');
    }
  }
  
  void _showSuccessMessage(smg){
    var message =SnackBar(
        padding: EdgeInsetsGeometry.fromLTRB(2, 40, 2, 20),
        backgroundColor: Colors.green,
        content: Text(smg, style: TextStyle(color: Colors.white),));
    ScaffoldMessenger.of(context).showSnackBar(message);
  }


  void _showErrorMessage(smg){
    var message =SnackBar(
      padding: EdgeInsetsGeometry.fromLTRB(2, 40, 2, 20),
      backgroundColor: Colors.red,
        content: Center(
          child: Text(smg, style: TextStyle(color: Colors.white),),)
    );
    ScaffoldMessenger.of(context).showSnackBar(message);
  }
  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Add item'),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.all(20.4),
        padding: EdgeInsets.fromLTRB(1, 1, 1, 3),
        decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(30),
              color: Colors.white
        ),
        child: Column(

          children: [
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controllerTitle,
                  decoration: InputDecoration(
                      // labelText: 'title',
                      hintText: 'enter title'
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controllerPrice,
                  decoration: InputDecoration(
                      // labelText: 'price',
                      hintText: 'enter price'
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controllerContent,
                  decoration: InputDecoration(
                      // labelText: 'content',
                      hintText: 'enter content'
                  ),
                ),
              ),
            ),
        
            Container(
              width: 300,
              padding: EdgeInsets.all(2),
              margin: EdgeInsets.fromLTRB(2, 10, 2, 10),
              decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(30.2)
              ),
              child: IconButton(
                  onPressed: _addItems,
                  icon: Icon(Icons.add)
              ),
            )
          ],
        ),
      ),
    );
  }
}

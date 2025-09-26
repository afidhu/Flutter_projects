import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:posts_project/models/postsModel.dart';

import '../services/postsService.dart';



class AddScreen extends StatefulWidget {

  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {

 final  ApiPosts myPostData =ApiPosts();
  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerPrice =TextEditingController();
  TextEditingController controllerContent =TextEditingController();


  String ?filepath;
 void _pickFile() async {
   FilePickerResult? result = await FilePicker.platform.pickFiles();

   if (result == null) return;

   final myFile = result.files.first;
   final fileBytes = File(myFile.path!).readAsBytesSync();
   final fileName = myFile.name;

   var request = http.MultipartRequest(
     'POST',
     Uri.parse('http://10.0.2.2:8000/api/posts-upload'),
   );

   request.files.add(http.MultipartFile.fromBytes('file', fileBytes, filename: fileName));

   var streamedResponse = await request.send();
   var response = await http.Response.fromStream(streamedResponse);

   if (response.statusCode == 200) {
     final responseData = jsonDecode(response.body);
     setState(() {
       filepath = responseData['url']; // store full URL from Laravel
     });
     print('File uploaded, URL: $filepath');
   } else {
     print('File upload failed: ${response.body}');
   }
 }



 void _addItems() async {
   Posts newPosts = Posts(
     title: controllerTitle.text,
     price: controllerPrice.text,
     content: controllerContent.text,
     file:filepath,
   );

    Navigator.pop(context);
   var isCreated = await myPostData.addPost(newPosts);
    print(isCreated);
   if(isCreated){
     print('data success created');
   }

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
              margin: EdgeInsets.all(20),
              width: 200,
              decoration:BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20)
              ),
              child: TextButton(
                  onPressed: _pickFile,
                  child: Icon(Icons.upload_file)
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

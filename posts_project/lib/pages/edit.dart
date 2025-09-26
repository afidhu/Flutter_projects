import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:posts_project/models/postsModel.dart';

import '../services/postsService.dart';
import 'home.dart';



class   EditScreen extends StatefulWidget {

  final postId;
  const EditScreen({super.key, this.postId});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {

  final  ApiPosts myPostData =ApiPosts();

  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerPrice =TextEditingController();
  TextEditingController controllerContent =TextEditingController();



  @override
  void initState() {
    super.initState();
     _singlePost();
  }

  var myData;
  void _singlePost() async{
     Posts singlePostdata =await myPostData.getSinglePost(widget.postId);
     setState(() {
       myData = singlePostdata;
       controllerTitle.text =singlePostdata.title!;
       controllerPrice.text =singlePostdata.price!;
       controllerContent.text = singlePostdata.content!;
     });
  }

  void _updatePost () async{
    Posts post = Posts(
      title: controllerTitle.text,
      price: controllerPrice.text,
      content: controllerContent.text,
    );
    bool success = await myPostData.updatePost(post, widget.postId);

    if(success){
      _showSuccessMessage('success updated');
      Navigator.pop(context);
    }
    else{
      _showErrorMessage('fail to Update');
    }
  }

void _showSuccessMessage(String smg){
    var message = SnackBar(
        content: Container(color: Colors.green,
          margin: EdgeInsets.all(20.2),
          child: Center(child: Text(smg, style: TextStyle(color:Colors.white,)),),)
    );
    ScaffoldMessenger.of(context).showSnackBar(message);
}

  void _showErrorMessage(String smg){
    var message = SnackBar(
        content: Container(color: Colors.red,
          margin: EdgeInsets.all(20.2),
          child: Center(child: Text(smg, style: TextStyle(color:Colors.white,)),),)
    );
    ScaffoldMessenger.of(context).showSnackBar(message);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Edit item'),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.all(20.4),
        padding: EdgeInsets.fromLTRB(1, 1, 1, 3),
        decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Colors.white
        ),
        child: myData ==null ? Center(child: CircularProgressIndicator(),)
            :
        Column(

          children: [
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controllerTitle,
                  decoration: InputDecoration(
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
                  onPressed: _updatePost,
                  icon: Icon(Icons.edit)
              ),
            )
          ],
        ),
      ),
    );
  }
}

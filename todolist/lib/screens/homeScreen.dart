import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';

import '../pages/addItem.dart';
import '../pages/editItem.dart';



class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  List MyData=[];
  Future allPosts() async {
    print('allPosts() started');
    try {
      final url = Uri.parse("http://192.168.1.2:8000/api/posts");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          MyData = data;
        });
      } else {
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e');
    }
  }

  @override
  void initState(){
    super.initState();
    allPosts();
  }


  void _goAddPage(){
    Navigator.push(context,
        MaterialPageRoute(
            builder: (context)=>AddScreen()
        )
    );
  }

  void _goEditPage(int id){
    Navigator.push(context,
        MaterialPageRoute(
            builder: (context)=>EditItem(postId: id)
        )
    );
  }

 Future _deleteItem(int id)async{
    
 } 

 void _openFile(PlatformFile file){
   OpenFile.open(file.path);
 }

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Expanded(
            child: SizedBox(
            height: 600,
              child: Scrollbar(
                thickness: 30,
                radius: Radius.circular(30),
                thumbVisibility: true,
                interactive: true,
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.all(40),
                  itemCount: MyData.length,
                    itemBuilder: (context, int index){
                      return ListTile(
                          leading: Text('1'),
                          title: Text('data'),
                          subtitle: Text('4'),
                          trailing: PopupMenuButton(

                            onSelected: (value){
                              if(value == 'edit'){
                                  _goEditPage(3);
                              }else if(value =='delete'){
                                  _deleteItem(5);
                              }
                            },

                              itemBuilder: (context){
                                return[
                                  PopupMenuItem(
                                      value: 'edit',
                                      child: Icon(Icons.edit),
                                  ),
                                  PopupMenuItem(
                                      value:'delete',
                                      child: Icon(Icons.delete),
                                  )
                                ];
                              }
                          ),
                      );
                    },
                ),
              ),
            ),
          ),
          SizedBox(
            width: 300,
            child: Container(
              color: Colors.green,
              width: 300,
              margin: EdgeInsets.all(20.1),
              child: IconButton(
                  onPressed: () async{
                    final myFile =await FilePicker.platform.pickFiles();
                      if(myFile == null) return;

                      final file= myFile.files.first;
                      _openFile(file);
                    },
                  icon: Icon(Icons.upload)
              ),
            ),
          ),
          
          
          SizedBox(
            child: Row(
              verticalDirection: VerticalDirection.up,
              textDirection: TextDirection.ltr,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FloatingActionButton(
                  highlightElevation: 30.3,
                  elevation: 30,
                  onPressed: _goAddPage,
                  child: Icon(Icons.add_circle),
                ),
              ],
            ),
          ),
        ],
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;



class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {

  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerPrice =TextEditingController();
  TextEditingController controllerContent =TextEditingController();

    String error ='';

  Future addData()async{
    final String title=controllerTitle.text;
    final String price =controllerPrice.text;
    final String context =controllerContent.text;
    final bodyData ={
      "title": title,
      "price": price,
      "content": context,
    };

    final url = Uri.parse('http://10.0.2.2:8000/api/posts');

    var response =await http.post(
        url,
        headers: {
          'content-Type':'application/json'
        },
        body: jsonEncode(bodyData));
    if(response.statusCode ==201 || response.statusCode ==200){
      // print(response.body);
      showSuccessMessage('Success');
    }else{
      showSErrorMessage('Error when add data');
      // print('error at:${response.statusCode}');
    }

  }
void showSuccessMessage(String msg){
    final message =SnackBar(content: Text(msg,
      style: TextStyle(color: Colors.green),
    ));
    ScaffoldMessenger.of(context).showSnackBar(message);
}
  void showSErrorMessage(String msg){
    final message =SnackBar(content: Text(msg,
      style: TextStyle(color: Colors.red),
    ));
    ScaffoldMessenger.of(context).showSnackBar(message);
  }



  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          SizedBox(
            height: 90,
            child: TextField(
              controller: controllerTitle,
              decoration: InputDecoration(
                helperText: 'enter well',
                  hintText: 'Enter Title'
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: TextField(
              controller: controllerPrice,
              decoration: InputDecoration(
                  hintText: 'Enter price'
              ),
            ),
          ),
          SizedBox(
            height: 90,
            child: TextField(
              controller: controllerContent,
              decoration: InputDecoration(
                  maintainHintSize:true,
                  hintText: 'Enter content'
              ),
              keyboardType: TextInputType.multiline,
              maxLines: 5,
              minLines: 5,
            ),
          ),
          SizedBox(
            height: 50,
            child: ElevatedButton(onPressed: addData,
                child: Text('Add Data')
            ),
          )
        ],
      ),
    );
  }
}

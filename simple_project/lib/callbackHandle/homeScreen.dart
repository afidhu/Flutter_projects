import 'package:flutter/material.dart';
import 'package:simple_project/callbackHandle/welcomePage.dart';


class MyHomePage extends StatelessWidget {
  final Function(String) MyFunctionName;

  const MyHomePage({super.key, required this.MyFunctionName});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    return Container(
      color: Colors.brown,
      width: 200,
      height: 100,
      margin: EdgeInsets.all(30),
      child: TextField(
        cursorColor: Colors.white70,
        textAlign: TextAlign.center,
        controller: controller,
        decoration: InputDecoration(
          labelText: 'Enter name',
          prefix: Icon(Icons.message),
          suffix: IconButton(
            onPressed: () {
              MyFunctionName(controller.text);
            },
            icon: Icon(Icons.send),
            splashColor: Colors.white70,
            color: Colors.white70,
          ),
        ),
      ),
    );
  }
}

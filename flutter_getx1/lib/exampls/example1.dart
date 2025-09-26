import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Example1 extends StatefulWidget {
  const Example1({super.key});

  @override
  State<Example1> createState() => _Example1State();
}

class _Example1State extends State<Example1> {
  @override

  final title =Get.arguments;
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("$title" ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          ListTile(
            onTap: (){
              Get.snackbar('Hello',"your welcome", borderRadius: 20, colorText: Colors.white, backgroundColor: Colors.black87);
            },
            title: Text('Snakbar in getx'),
          ),
          ListTile(
            onTap: (){
              Get.defaultDialog(
                title: "Success Getx",
                  backgroundColor: Colors.white,
                content: Container(
                  color: Colors.white,
                  child: Text('learn Get x well'),
                )
              );
            },
            title: Text('Diolog in getx'),
          )
          ,
          ListTile(
            onTap: (){
              Get.bottomSheet(
                Container(
                  color: Colors.white,
                  width: double.infinity,
                  height: 100,
                  child: Text('Well this is bottum sheet'),
                )
              );
            },
            title: Text('Bottomsheet in getx'),
          )
        ],
      ),

    );
  }
}

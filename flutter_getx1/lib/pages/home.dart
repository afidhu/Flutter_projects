import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../API/controlller/themcontroller.dart';
import '../API/views/home.dart';
import '../exampls/example1.dart';
import '../todos/todo1.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  ThemeController themeControl =Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title:const Text("GetX Demo"),
        centerTitle: true,
        leading:Icon(Icons.menu),
        actions: [
          Icon(Icons.verified_user),
        ],
      ),
      body: Column(
        children: [
          ListTile(
            onTap: (){
              //THIS WAS WITHOUT USE GETX
              // Navigator.push(context,
              //     MaterialPageRoute(
              //         builder: (context)=>Example1()
              //     )
              // );
              //THIS WAS WITH USE GETX
              Get.to(()=>Example1(), arguments: "GetX Example1");
            },
            leading: Icon(Icons.person_outlined),
            title: Text('example'),
          ),
          ListTile(
            onTap: (){
              Get.to(()=>TodoScreen(),curve: Curves.bounceInOut, duration: Duration(seconds: 3));
            },
            leading: Icon(Icons.person_outlined),
            title: Text('get Todo'),
          ),
          ListTile(
            onTap: (){
              Get.to(()=>ApiHomeScreen());
            },
            leading: Icon(Icons.api),
            title: Text('Go to API'),

          ),

             GestureDetector(

               onTap: (){
                 Get.defaultDialog(
                   title: 'Theme',
                   backgroundColor: Colors.white,
                   content: Column(
                     children: [
                       Text('Change Theme'),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         spacing: 5.5,
                         children: [
                            MaterialButton(
                               onPressed: themeControl.changeDark,
                              color: Colors.black,
                               child: Text('dark', style: TextStyle(color: Colors.white),),
                            ),
                            TextButton(
                               onPressed: themeControl.changeWhite,
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.blue
                              ),
                               child: Text('white', style: TextStyle(color: Colors.white),),
                            ),
                         ],
                       )
                     ],
                   ),

                 );
               },
               child: Icon(Icons.color_lens, ),
             )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_getx_full_complete/tutorials/tu1.dart';
import 'package:flutter_getx_full_complete/tutorials/tu2.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Home Screen"),
          centerTitle: true,
        ),
            body:Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MaterialButton(
                    color: Colors.purple,
                      onPressed: (){
                        Get.to(()=>Tu1());
                      },
                    child: Text('Tu1'),
                  ),
                  MaterialButton(
                    color: Colors.orange,
                    onPressed: (){
                      Get.to(()=>Tu2());
                    },
                    child: Text('Tu2'),
                  )
                ],
              ),
            ) ,
      );
  }
}

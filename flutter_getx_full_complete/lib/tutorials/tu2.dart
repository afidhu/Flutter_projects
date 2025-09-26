import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/incremnt.dart';

class Tu2 extends StatefulWidget {
  const Tu2({super.key});

  @override
  State<Tu2> createState() => _Tu2State();
}

class _Tu2State extends State<Tu2> {
  MyIncrementController controller =Get.put(MyIncrementController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Increment'),
      ),
      body: Obx(()=>Center(
        child: Column(
          children: [
            Text('Number ${controller.number}'),

            MaterialButton(
              color: Colors.purple,
                onPressed: (){
                  controller.increment();
                },
              child: Icon(Icons.add_circle),
            )
          ],
        ),
      )),
    );
  }
}

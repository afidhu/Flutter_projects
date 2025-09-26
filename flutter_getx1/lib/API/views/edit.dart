import 'package:flutter/cupertino.dart' as isSinglleData;
import 'package:flutter/material.dart';
import 'package:flutter_getx1/API/model/postsModel.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controlller/postcontroller.dart';

class EditItemScreen extends StatefulWidget {
  const EditItemScreen({super.key});

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  PostController controller =Get.put(PostController());
  TextEditingController controllerTitle = TextEditingController();
  TextEditingController controllerPrice = TextEditingController();
  TextEditingController controllerContent = TextEditingController();
  var id = Get.arguments;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getItemById(id);

  }


  void _EditDataHandle(){
  controller.UpdateData(id);
  }



  @override
  Widget build(BuildContext context) {
    return Obx(()=> Scaffold(
      appBar: AppBar(
        title: Text('${controller.postItem.value.id}'),
      ),
      body: controller.isSinglleData.value? CircularProgressIndicator() : Container(
        child: Column(
          children: [
            TextField(
              controller:controller.controllerTitle
            ),
            TextField(
                controller:controller.controllerPrice
            ),
            TextField(
                controller:controller.controllerContent
            ),

            FilledButton(
                onPressed: _EditDataHandle,
                child: Text('Update')
            )
          ],
        ),
      ),
    )
    );
  }
}

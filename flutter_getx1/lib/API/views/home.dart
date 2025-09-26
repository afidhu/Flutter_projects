import 'package:flutter/material.dart';
import 'package:flutter_getx1/API/model/postsModel.dart';
import 'package:get/get.dart';
import '../controlller/postcontroller.dart';
import 'edit.dart';

class ApiHomeScreen extends StatefulWidget {
  const ApiHomeScreen({super.key});

  @override
  State<ApiHomeScreen> createState() => _ApiHomeScreenState();
}

class _ApiHomeScreenState extends State<ApiHomeScreen> {
  // final controller = Get.put(PostController());
  PostController controller =Get.put(PostController());

  TextEditingController controllerTitle = TextEditingController();
  TextEditingController controllerPrice = TextEditingController();
  TextEditingController controllerContent = TextEditingController();

  void submitDataHandle() {
controller.addDataControl();
Get.back();
  }


  void _deletItem(String id){
    controller.deleteItem(id);
    // Get.to(()=>EditItemScreen(),arguments: id);
  }

  void _editItem(String id){
    // controller.getItemById(id);
    Get.to(()=>EditItemScreen(),arguments: id);
    print(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('API Data')),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: controller.allPost.length,
                itemBuilder: (context, index) {
                  var data = controller.allPost[index];
                  // return Text('${data.title}');
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 20,
                      child: Icon(Icons.data_array),
                    ),
                    title: Text('${data.title}'),
                    trailing:PopupMenuButton(
                      onSelected: (val){
                        if(val == 'delete'){
                         _deletItem('${data.id}');
                        }
                        else if(val == 'edit'){
                          _editItem('${data.id}');
                        }
                      },

                        itemBuilder: (context){
                          return [
                            PopupMenuItem(
                              value: 'delete',
                                child: Icon(Icons.delete)
                            ),
                            PopupMenuItem(
                              value: 'edit',
                                child: Icon(Icons.edit)
                            )
                          ];
                        }
                    )
                  );
                },
              ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.bottomSheet(
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                spacing: 10.1,
                children: [
                  TextField(
                    controller:controller.controllerTitle,
                    style: TextStyle(color: Colors.purple),
                    decoration: InputDecoration(
                      hintText: 'enter title',
                      fillColor: Colors.black,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  TextField(
                    controller: controller.controllerPrice,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.purple),
                    decoration: InputDecoration(
                      hintText: 'enter price',
                      fillColor: Colors.black,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  TextField(
                    controller: controller.controllerContent,
                    style: TextStyle(color: Colors.purple),
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      hintText: 'enter content',
                      fillColor: Colors.black,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  // SizedBox(height: 50,),
                  Container(
                      width: 100,   // width: Get.width*.2,
                      height: 49  ,                   // height: Get.height*.10,
                    margin: EdgeInsets.fromLTRB(1, 1, 1, 20),
                    child: FilledButton(
                      // style: ,
                      onPressed: submitDataHandle,
                      child: Text('Add'),
                    ),
                  ),
               ],
              ),
            ),
          );
        },
        child: Icon(Icons.add_circle),
      ),
    );
  }
}

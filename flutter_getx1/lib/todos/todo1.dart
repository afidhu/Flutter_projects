import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

  List items=[].obs;

  TextEditingController controllerItem =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo app'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Obx(()=>ListView.builder(
        itemCount: items.length,
          itemBuilder: (context, index){
            return  ListTile(
              leading: Icon(Icons.library_add),
              title: Text('${items[index]}'),
              trailing:IconButton(
                  onPressed: (){
                    Get.defaultDialog(
                      title: "DELETE",
                      backgroundColor: Colors.white,
                      content: Container(
                        child: Column(
                          children: [
                            Text('Are you sure you want to delete this item?'),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                MaterialButton(
                                  color: Colors.green,
                                    onPressed:(){
                                      Get.back();
                                    },
                                  child: Text('Cancel'),
                                ),
                                MaterialButton(
                                  color: Colors.red,
                                  onPressed:(){
                                    items.removeAt(index);
                                    Get.back();
                                    // setState(() {
                                    //
                                    // });
                                  },
                                  child: Text('Yes'),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    );
                  },
                  icon:Icon(Icons.delete, color: Colors.red,)
              )
            );
          }
      ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Get.bottomSheet(
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                    // bottomLeft: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      margin: EdgeInsets.all(20),
                      child: SizedBox(
                        child: TextField(
                          controller: controllerItem,
                          enabled: true,
                          decoration: InputDecoration(
                            hintText: 'enter item name',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20)
                            )
                          ),
                        ),
                      ),
                    ),
                    MaterialButton(
                        onPressed: (){
                          if(controllerItem.text.isEmpty){
                            Get.snackbar('Error', 'enter item name',backgroundColor: Colors.black87, colorText: Colors.white);
                            return;
                          }
                          items.add(controllerItem.text);
                          controllerItem.clear();
                          Get.back();
                          // setState(() {
                          //
                          // });
                        },
                      child: Text("Add item"),
                    )
                  ],
                ),
              )
            );
          },
        child: Icon(Icons.add),
      ),
    );
  }
}

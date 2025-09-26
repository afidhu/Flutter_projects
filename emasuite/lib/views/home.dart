import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/systemsController.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  SystemController systemController = Get.put(SystemController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(bottomLeft:Radius.circular(20),bottomRight:Radius.circular(20))
        ),
        elevation: 10,
        title: Text('List Of Systems',style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold), ),
        centerTitle: true,

      ),
      body: Container(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: 17,
                  itemBuilder: (context, index){
                    return Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        border: BoxBorder.all(width: 1, color:Colors.white38 ),
                        borderRadius: BorderRadius.circular(10),
                       boxShadow: [
                         BoxShadow(
                           color: Colors.blueGrey,
                           offset: Offset(01, 05),
                         )
                       ]
                        
                      ),
                      child: ListTile(
                        leading: Text('$index',style: TextStyle(color: Colors.white, fontSize: 20), ),
                        title: Text('System  $index',
                          overflow:  TextOverflow.ellipsis,
                          maxLines: 2,
                          style: TextStyle(
                          color: Colors.white,
                          fontStyle: FontStyle.values.last,
                          fontSize: 20.2
                        ),),
                        trailing:GestureDetector(
                          onTap: (){
                            systemController.viewSystem('$index');
                          },
                          child:  Icon(Icons.remove_red_eye, color: Colors.yellowAccent,),
                        )
                      ),
                    );
                  },
              ),
            )
          ]
        ),
      ),
    );
  }
}

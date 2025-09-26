import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/systemsController.dart';


class SystemView extends StatefulWidget {
  const SystemView({super.key});

  @override
  State<SystemView> createState() => _SystemViewState();
}

class _SystemViewState extends State<SystemView> {

  SystemController controller = Get.put(SystemController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(bottomLeft:Radius.circular(20),bottomRight:Radius.circular(20))
        ),
        elevation: 10,
        bottomOpacity:100,
        title: Text('System Details', style: TextStyle(
          color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 30
        )
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            backgroundBlendMode: BlendMode.colorBurn,
            color: Colors.white,
            border: BoxBorder.all(width: 0, color: Colors.grey),
            boxShadow: [
              BoxShadow(
                blurStyle: BlurStyle.outer,
                color: Colors.black12,
               blurRadius: 200,
                spreadRadius: 200

              )
            ]

          ),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: 3,
                    itemBuilder: (context, index){
                      return ListTile(
                          // leading: Text('$index'),
                          title: Text('${index+1}: title ',overflow: TextOverflow.ellipsis,maxLines: 2, style: TextStyle(
                            letterSpacing: 2,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            overflow: TextOverflow.ellipsis,
                          ),),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            // mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Text('What it does for you', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),),
                                  Container(child: Text('This is..............'),)
                                ],
                              ),
                              Text('Key Benefits',style: TextStyle(fontWeight: FontWeight.w600),),
                              Container(
                                margin: EdgeInsets.all(10),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: ClampingScrollPhysics(),
                                  itemCount: 3,
                                    itemBuilder: (context,index){
                                      return ListTile(
                                        leading: Icon(Icons.circle, size: 10),
                                        title: Container(
                                          margin: EdgeInsets.all(3),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              color: Colors.white10,
                                          ),
                                          child: Text('Benefit $index',style: TextStyle(
                                              fontWeight: FontWeight.w400,color: Colors.black87 ),
                                          ),
                                        ),
                                      );
                                    },
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.fromLTRB(Get.width*.6, 0, 0, 0),
                                width: 180,
                                child: ElevatedButton(
                                  onPressed: (){},
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(Colors.redAccent),
                                    padding: WidgetStateProperty.all(EdgeInsets.fromLTRB(Get.width*.01, 0, 0, 0))
                                  ),
                                  child: Text('Demo', style: TextStyle(color: Colors.white),),
                                ),
                              )
                            ],
                          ),

                      );
                    },
                ),
              )
            ],
          ),
        ),
    );
  }
}

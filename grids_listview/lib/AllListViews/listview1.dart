import 'package:flutter/material.dart';

class MyListView1 extends StatelessWidget {
  const MyListView1({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: ListView(
        // scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.all(20.4),
        // keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual, //Keyboard does not disappear when scroll
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, //Keyboard  disappear

        prototypeItem: SizedBox(height: 200,), //This apply in all list
        children: [
          Container( color: Colors.white70,height: 1, width: 100,

            child: TextField(style: TextStyle(color: Colors.amber),onTap: (){},),
          ),

          Container( color: Colors.black87,height: 110, width: 100, ),
          Container( color: Colors.white,height: 110, width: 100, ),
          Container( color: Colors.redAccent,height: 110, width: 100, ),
          Container( color: Colors.green,height: 110, width: 100, ),
          Container( color: Colors.purple,height: 110, width: 100, )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class MyGridView extends StatefulWidget {
  const MyGridView({super.key});

  @override
  State<MyGridView> createState() => _MyGridViewState();
}

class _MyGridViewState extends State<MyGridView> {
  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      interactive: true,
      thickness: 20,
      radius: Radius.circular(29),
      child: GridView(
        // padding: EdgeInsets.all(20),
        physics: BouncingScrollPhysics(),
          // gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
          //     // crossAxisCount: 2,
          //   crossAxisCount: 3,
          //   mainAxisSpacing: 8,
          //   crossAxisSpacing: 8,
          //   childAspectRatio: 1.0,
          //   mainAxisExtent: 100,
          // ),

        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 300
        ),
              children: [
                _myBox(1),
                _myBox(12),
                _myBox(13),
                _myBox(14),
                _myBox(15),
                _myBox(16),
                _myBox(17),
                _myBox(18),
                _myBox(19),
                _myBox(10),
      
      
      
              ],
      ),
    );
  }
}


Widget _myBox( int index){
    return Container(
      width: 100,
      height: 100,
      color: Colors.amber,
      margin: EdgeInsets.all(10),
      child: Center(child: Text('Item :$index'),)
    );
}
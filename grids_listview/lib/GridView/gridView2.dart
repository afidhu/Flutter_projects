import 'package:flutter/material.dart';

class MyGridView3 extends StatefulWidget {
  const MyGridView3({super.key});

  @override
  State<MyGridView3> createState() => _MyGridView3State();
}

List<dynamic> myList = [
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma'),
  (text:'juma')

];


class _MyGridView3State extends State<MyGridView3> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // primary: false,
      // scrollDirection: Axis.horizontal,
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.all(20.1),
      itemCount: myList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          mainAxisExtent: 100
        ),
        itemBuilder: (BuildContext context, int index){
          return _Mygrid(index);
        }
    );
  }
}

//
Widget _Mygrid(int index){
  return Container(
        width: 100,
         height: 100,
        color: Colors.purple,
        child: Center(child: Text(myList[index].text),),
  );
}


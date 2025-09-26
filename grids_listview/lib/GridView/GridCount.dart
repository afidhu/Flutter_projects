import 'package:flutter/material.dart';

class MyGridCount extends StatefulWidget {
  const MyGridCount({super.key});

  @override
  State<MyGridCount> createState() => _MyGridCountState();
}

class _MyGridCountState extends State<MyGridCount> {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
        crossAxisCount: 3,
      childAspectRatio: 1.4,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      padding: EdgeInsets.all(20.1),
      physics: BouncingScrollPhysics(),

      children: [
        _myLists(0),
        _myLists(1),
        _myLists(2),
        _myLists(3),
        _myLists(4),
        _myLists(5),
        _myLists(6),
        _myLists(7),
        _myLists(8),
        _myLists(10),

        _myLists(5),
        _myLists(6),
        _myLists(7),
        _myLists(8),
        _myLists(10),

        _myLists(5),
        _myLists(6),
        _myLists(7),
        _myLists(8),
        _myLists(10),
      ],
    );
  }
}

Widget _myLists(int index){
  return Container(
    width: 100,
    height: 100,
    color: Colors.amber,
    child: Center(
      child: Text('HELLO ${index+1}'),
    ),
  );
}
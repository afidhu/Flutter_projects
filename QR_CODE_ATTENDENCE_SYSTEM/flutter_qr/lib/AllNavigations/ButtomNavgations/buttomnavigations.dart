import 'package:flutter/material.dart';
import 'package:flutter_qr/views/home.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {

  var currentIndex =0;

  List<Widget> allBottomNav=[
    HomePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:allBottomNav[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (val){
          setState(() {
            currentIndex =val;
          });
        },
        items:[
            BottomNavigationBarItem(
                icon: Icon(Icons.home),
              label: 'Home'
            ),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: 'Home'
          ),
        ],
      ) ,
    );
  }
}

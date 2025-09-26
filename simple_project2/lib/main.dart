import 'package:flutter/material.dart';

import 'Pages/favarites.dart';
import 'Screens/ProfileScreen.dart';
import 'Screens/homeScreen.dart';

void main(){
  return runApp(MyApp());
}



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  int mycurrentIndex =1;
  List <Widget> MyBottomBar =[
    MyProfilePage(),
    MyHomePage(),
    MyFavaritePage()
  ];




  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
          body:MyBottomBar[mycurrentIndex],
          bottomNavigationBar:  BottomNavigationBar(
            currentIndex:mycurrentIndex,
            unselectedItemColor: Colors.black87,
            selectedItemColor: Colors.blue,

            onTap: (val){
              setState(() {
                mycurrentIndex=val;
              });
            },
            items: [
              BottomNavigationBarItem(
                  label: 'Favarite',
                  icon: Icon(Icons.favorite)
              ),
              BottomNavigationBarItem(
                  label: 'Home',
                  icon: Icon(Icons.home)
              ),
              BottomNavigationBarItem(
                  label: 'products',
                  icon: Icon(Icons.food_bank_rounded)
              ),
            ],
          )
      ),
    );
  }
}




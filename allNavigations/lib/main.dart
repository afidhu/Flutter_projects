import 'package:flutter/material.dart';

import 'Screens/favouriteScreen.dart';
import 'Screens/homeScreen.dart';
import 'Screens/profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
    );
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  int MycurrentIndex=1;

  List <Widget> MyButtonPages=[
    HomePage(),
    FavouritePage(),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyButtonPages[MycurrentIndex],
      bottomNavigationBar: BottomNavigationBar(
       // currentIndex: 2,
        currentIndex: MycurrentIndex,
        onTap: (val){
          setState(() {
            MycurrentIndex=val;
          });
        },
        showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedItemColor: Colors.blue,
          // unselectedFontSize: 10,
          unselectedItemColor: Colors.brown,
          items:[
            BottomNavigationBarItem(
                icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'favourite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'profile',
            ),
          ]
      ),

    );
  }
}

import 'package:flutter/material.dart';


class DrawerNavigation extends StatefulWidget {
  const DrawerNavigation({super.key});

  @override
  State<DrawerNavigation> createState() => _DrawerNavigationState();
}

class _DrawerNavigationState extends State<DrawerNavigation> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 10,
        shadowColor: Colors.deepOrange,
        backgroundColor: Colors.grey,
         child: Column(
           children: [
             ListTile(
               leading: Icon(Icons.home),
               title: Text('Home'),
             )
           ],
         ),

    );
  }
}

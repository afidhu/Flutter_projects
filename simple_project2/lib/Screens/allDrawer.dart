import 'package:flutter/material.dart';
import 'package:simple_project/Screens/settingScreen.dart';

import 'ProfileScreen.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Column(
     crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 400,
          height: 100,

         child: Container(
           color: Colors.blue,
           width: 300,
           height: 50,
           child: CircleAvatar(
             child:Icon(Icons.account_circle_sharp),
           ),
         ),
        ),
        ListTile(
          onTap: (){
            Navigator.push(context,
                MaterialPageRoute(
                    builder: (context)=>MyProfilePage()
                )
            );
          },
          leading: Icon(Icons.account_circle_sharp),
          title: Text('my profile',),
        ),
        Divider(height: 1, thickness: 3, color: Colors.white70, indent: 10, endIndent: 70,),
        ListTile(
          onTap: (){
            Navigator.push(context,
                MaterialPageRoute(
                    builder: (context)=>MySetting(),
                )
            );
          },
          leading: Icon(Icons.settings),
          title: Text('setting',),
        ),
      ],
    );
  }
}

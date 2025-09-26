import 'package:flutter/material.dart';
import 'package:navigations/Screens/favouriteScreen.dart';

import 'foodPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Home page'),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
      
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(10, 10, 3, 3),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.all(20),
              ),
                onPressed: (){
                  Navigator.push(
                      context,
                    MaterialPageRoute(
                        builder: (context)=>FoodPage(name:'Banana')
                    )
                  );
                }, 
                child: Text('Go food page')
            ),
          )
        ],
      ),
       drawer:MyDrawer(),
    );
  }
}



class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.grey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // SizedBox(height: 10,),
          Container(
            color: Colors.blue,
            alignment: Alignment(1, 1),
            child: Center(
              child: CircleAvatar(
                radius: 40,
                child: Icon(Icons.account_circle_sharp),
              ),
            )
          ),
          Divider(height: 1, thickness: 3,indent: 10, endIndent: 10),
          ListTile(
            leading: Icon(Icons.home, color: Colors.blue,),
            title: Text('Home 1'),

          ),
          Divider(height: 1, thickness: 3,indent: 10, endIndent: 10),
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.green,),
            title: Text('favorite '),
            onTap: (){
              Navigator.push(context,
                MaterialPageRoute(
                    builder: (context)=>FavouritePage()
                ),
              );
            },
          ),
          Divider(height: 1, thickness: 3,indent: 10, endIndent: 10),
          ListTile(
            leading: Icon(Icons.roundabout_left_rounded, color: Colors.black87,),
            title: Text('About'),
          ),
          Divider(height: 1, thickness: 3, indent: 10, endIndent: 10,),
        ],
      )
    );
  }
}

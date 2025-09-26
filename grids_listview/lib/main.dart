import 'package:flutter/material.dart';
import 'package:grids_listview/AllListViews/listView2.dart';
import 'package:grids_listview/AllListViews/listview1.dart';
import 'package:grids_listview/AllListViews/scrollBar.dart';
import 'package:grids_listview/GridView/gridView2.dart';
import 'package:grids_listview/GridView/gridview1.dart';

import 'GridView/GridCount.dart';
import 'GridView/GridCustom.dart';

void main(){
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('List && Grids'),
          centerTitle: true,
        ),
        // body: MyListView1()
        //   body: MyListView2()
        //   body: MyListView3()
        // body: MyGridView(),
        // body: MyGridView3(),
        //   body: MyGridCount(),
        body: MyListsAnimals(),
      ),
    );
  }
}

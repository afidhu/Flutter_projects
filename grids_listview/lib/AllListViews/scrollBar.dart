import 'package:flutter/material.dart';

class MyListView3 extends StatelessWidget {
  const MyListView3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thickness: 40,
      thumbVisibility: true,
      interactive: true,
      radius: Radius.circular(39),
      child: ListView(
        padding: EdgeInsets.all(20),
        children: [
          SizedBox(
            width: 400,
            height: 200,
            child:  Container(
                color: Colors.indigo,
                child: Center(
                  child: Text('Item 1', style:  TextStyle(color: Colors.white70),),
                )
            ),
          ),
          SizedBox(height: 10,),
          SizedBox(
            width: 300,
            height: 100,
      
      
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, int index){
                  return   Container(
                      margin: EdgeInsets.all(20),
                      width: 100,
                      height: 40,
                      color: Colors.lightBlue,
                      child: Center(
                        child: Text('${index+1}', ),
                      )
                  );
                }
      
            ),
      
      
      
          ),
          SizedBox.fromSize(size: Size(23, 23),),
          SizedBox(
            width: 400,
            height: 200,
            child:  Container(
                color: Colors.indigo,
                child: Center(
                  child: Text('Item 1', style:  TextStyle(color: Colors.white70),),
                )
            ),
          ),
          SizedBox(height: 10,),
          SizedBox(
            width: 400,
            height: 200,
            child:  Container(
                color: Colors.indigo,
                child: Center(
                  child: Text('Item 1', style:  TextStyle(color: Colors.white70),),
                )
            ),
          ),
          SizedBox(height: 10,),
          SizedBox(
            width: 400,
            height: 200,
            child:  Container(
                color: Colors.indigo,
                child: Center(
                  child: Text('Item 1', style:  TextStyle(color: Colors.white70),),
                )
            ),
          ),
          SizedBox(height: 10,),
          SizedBox(
            width: 400,
            height: 200,
            child:  Container(
                color: Colors.indigo,
                child: Center(
                  child: Text('Item 1', style:  TextStyle(color: Colors.white70),),
                )
            ),
          ),
        ],
      ),
    );
  }
}

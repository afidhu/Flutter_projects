import 'package:flutter/material.dart';
class FoodPage extends StatelessWidget {

  final name;
  const FoodPage({super.key, this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Food Page'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Center(
            child: Text(' Food name is $name'),

          ),
          
          Container(
            width: 200,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(30.2)
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: EdgeInsets.all(1),

              ),

                onPressed: (){
                  Navigator.pop(context);
                },
                child: Text('G back',
                  style: TextStyle(
                    color: Colors.white
                  ),
                )
            ),
          )
        ],
      )
      
    );
  }
}

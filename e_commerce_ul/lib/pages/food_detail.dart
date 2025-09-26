import 'package:flutter/material.dart';

class FoodDetail extends StatefulWidget {
  const FoodDetail({super.key});

  @override
  State<FoodDetail> createState() => _FoodDetailState();
}

class _FoodDetailState extends State<FoodDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.fromLTRB(10, 50, 11, 1),
        width: double.infinity,
        height: double.infinity,
        // color: Colors.blue,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'images/img2.jpg',
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 100,
                  child: GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back, color: Colors.blueAccent, size: 40,),
                  ),
                ),
              ],

            ),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Pizza', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
                Row(
                  children: [
                    ElevatedButton(
                        onPressed: (){},
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(Colors.blue)
                        ),
                        child: Icon(Icons.add,color: Colors.white,)
                    ),
                    Text('1', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    ElevatedButton(
                        onPressed: (){},
                        style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(Colors.red)
                        ),
                        child: Icon(Icons.remove, color: Colors.white,)
                    ),
                  ],
                )
              ],
            ),
            
            Text("In general, developing a mobile There are many frameworks available to develop a mobile application. Android provides a native framework based on Java language and iOS provides a native framework based onObjective-C / Shift language. ",
            textAlign: TextAlign.justify ,
                maxLines: 10,
                overflow: TextOverflow.ellipsis,

                style: TextStyle(
                  // overflow: TextOverflow.ellipsis
                  letterSpacing: 2
              ),
            ),

            Container(
              // width: 450,
              height: 100,
              margin: EdgeInsets.fromLTRB(1, 50, 1, 1),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    offset: Offset(10, 10)
                  )
                ],
                color: Colors.red,
                borderRadius: BorderRadius.circular(15),
                border: BoxBorder.all(width: 1)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Text('Total Price', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('\$ 299.00', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),)
                    ],
                  ),
                  ElevatedButton(
                      onPressed: (){},
                      child: Text('Add to Cart', style: TextStyle( fontWeight: FontWeight.w900))
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

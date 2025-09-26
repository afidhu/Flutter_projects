import 'package:flutter/material.dart';

import '../modal/product.dart';
import 'allDrawer.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override

  List <Products> allProducts =<Products>[
    Products(title: 'apple', content: 'sss',  image: 'assets/images/17.jpg'),
    Products(title: 'apple', content: 'sss', image: 'assets/images/01.jpg'),
    Products(title: 'apple', content: 'sss',  image: 'assets/images/02.jpg'),
    Products(title: 'apple', content: 'sss', image: 'assets/images/03.jpg'),
    Products(title: 'apple', content: 'sss',  image: 'assets/images/04.jpg'),
    Products(title: 'apple', content: 'sss', image: 'assets/images/05.jpg'),
    Products(title: 'apple', content: 'sss',  image: 'assets/images/06.jpg'),
    Products(title: 'apple', content: 'sss', image: 'assets/images/07.jpg'),
    Products(title: 'apple', content: 'sss',  image: 'assets/images/08.jpg'),
    Products(title: 'apple', content: 'sss', image: 'assets/images/09.png'),
  ];



  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Home Page'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(
            width: 300,
            height: 200,
            child:ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: allProducts.length,
                itemBuilder: (context, int index){
                  return SizedBox(
                      child: Container(

                        margin: EdgeInsets.all(10),
                        width: 300,
                        height: 70,
                        color: Colors.black87,
                        child:  Image.asset(allProducts[index].image),
                        // child: Center(child: Text('${allProducts[index].title}', style: TextStyle(color: Colors.white70),)),
                      )
                  );
                }
            ),

          ),

        Expanded(
          child :  GridView.builder(
                itemCount: 20,
                padding: EdgeInsets.all(10),
                scrollDirection: Axis.horizontal,
                // physics: BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisSpacing: 3,
                    crossAxisSpacing: 3
                ),
                itemBuilder: (context, int index){

                  return SizedBox(
                    child: Container(
                      width: 10,
                      height: 10,
                      color: Colors.amber,
                      child: Text('data ${index+1}'),

                    ),
                  );
                }
            ),
          )
         ,
         Expanded(
           child:  GridView.builder(
               itemCount: 20,
               padding: EdgeInsets.all(10),
               physics: BouncingScrollPhysics(),
               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 2,
                 mainAxisSpacing: 3,
                 crossAxisSpacing: 3
               ),
               itemBuilder: (context, int index){

                 return Container(
                   width: 100,
                   height: 200,
                   color: Colors.brown,
                   child: Text('data ${index+1}'),

                 );
               }
           ),
         )
        ],
      ),

      drawer: MyDrawer(),
    );
  }
}

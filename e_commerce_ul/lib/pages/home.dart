import 'package:flutter/material.dart';

import '../Navigations/bottom.dart';
import '../model/categorylist.dart';
import 'food_detail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Categories> categoriesList = [
    Categories(
      title: "wali",
      imgurl: Image.asset('images/img2.jpg', fit: BoxFit.cover),
    ),
    Categories(
      title: "piza",
      imgurl: Image.asset('images/img3.jpg', fit: BoxFit.cover),
    ),
    Categories(title: "sanali", imgurl: Image.asset('images/img4.jpg')),
    Categories(title: "baga", imgurl: Image.asset('images/img5.jpg')),
    Categories(title: "ugali", imgurl: Image.asset('images/img6.jpg')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
          Container(
            margin: EdgeInsets.fromLTRB(1, 1, 20, 1),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: Image.asset(
                'images/pro.jpg',
                fit: BoxFit.cover,
                height: 50,
                width: 50,
                alignment: Alignment(11, 1.1),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Get your food",
              style: TextStyle(color: Colors.black87, fontSize: 20),
            ),
            Text(
              "Delivered!",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categoriesList.length,
                itemBuilder: (context, index) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey,
                              offset: Offset(1.0, 3.1),
                              blurRadius: 1,
                            ),
                          ],
                          border: BoxBorder.all(width: 1),
                        ),
                        margin: EdgeInsets.all(10),
                        padding: EdgeInsets.all(4),
                        child: Row(
                          children: [
                            MaterialButton(
                              onPressed: () {},
                              // elevation: 20.2,
                              child: SizedBox(
                                width: 50,
                                height: 50,
                                child: categoriesList[index].imgurl,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "${categoriesList[index].title}",
                              style: TextStyle(wordSpacing: 20),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Expanded(
              flex: 8,
              child: GridView.builder(
                physics: BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: categoriesList.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(
                              builder: (context)=>FoodDetail()
                          )
                      );
                    },
                    child: Card(
                      elevation: 10.2,
                      child: Container(
                        width: 70,
                        height: 70,
                        // color: Colors.red,
                        margin: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          // borderRadius: BorderRadius.circular(20),
                          border: BoxBorder.all(
                            width: 1,
                            color: Colors.white60,
                            strokeAlign: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 2,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Stack(
                             fit: StackFit.loose,
                             children: [
                               ClipRRect(
                                 borderRadius: BorderRadius.circular(10),
                                 child: SizedBox(
                                   width: double.infinity,
                                   height: 60,
                                   child: categoriesList[index].imgurl,
                                 ),
                               ),
                             ],
                            ),
                            Text('Piza'),
                            Text(
                              'welcome to edit it',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Text('Tsh 360 ', style: TextStyle(fontWeight: FontWeight.bold),),
                                  ElevatedButton(
                                    style: ButtonStyle(
                                      backgroundColor:WidgetStatePropertyAll(Colors.red)
                                    ),
                                    onPressed: () {},
                                    child: Icon(
                                      Icons.add_circle,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

    );
  }
}

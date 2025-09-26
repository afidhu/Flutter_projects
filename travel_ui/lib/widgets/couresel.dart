import 'package:flutter/material.dart';

import '../model/travel.dart';

class CourselPage extends StatefulWidget {
  const CourselPage({super.key});

  @override
  State<CourselPage> createState() => _CourselPageState();
}

class _CourselPageState extends State<CourselPage> {



  List<Travel> travelList =[
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img6.jpg', fit: BoxFit.cover,)),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img2.jpg', fit: BoxFit.cover,)),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img3.jpg', fit: BoxFit.cover,)),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img4.jpg', fit: BoxFit.cover,)),
  ];



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text('Top courcels',
              style: TextStyle(
                color: Colors.black87,
                fontFamily: "Montserrat",
                fontWeight: FontWeight.bold,
                fontSize: 22.2,
                letterSpacing: 1.2,
              ),
            ),
            GestureDetector(
              onTap: (){
                setState(() {
                  print("see all");
                });
              },
              child: Text("see All",
                style: TextStyle(
                  color: Colors.blue,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          // color: Colors.blue,
          height: 200,
          child: ListView.builder(
              itemCount: travelList.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index){
                return Container(
                  width: 210,
                  margin: EdgeInsets.all(10),
                  // color: Colors.red,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.3),
                        child: travelList[index].imgurl,
                      ),


                      Positioned(
                        left: 0.10,
                        bottom: 0.0,
                        child: Container(
                          width: 210,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(topRight: Radius.circular(20),topLeft: Radius.circular(20)),
                            color: Colors.white,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text("${travelList[index].title}"),
                              Text("${travelList[index].decription}"),
                            ],
                          ),
                        ),
                      ),

                    ],
                  ),
                );
              }
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../model/travel.dart';

class Destionationscreen extends StatefulWidget {
  final destionate;
  const Destionationscreen({super.key, this.destionate});

  @override
  State<Destionationscreen> createState() => _DestionationscreenState();
}

class _DestionationscreenState extends State<Destionationscreen> {

  List<Travel> travelList =[
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img1.jpg')),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img9.jpg')),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img3.jpg')),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img4.jpg')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white24,
        title: Text('Destination screen'),
      ),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(1.9, 10.9),
                      blurRadius: 6.1
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20)
                ),
                child:ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child:  widget.destionate,
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 30, horizontal: 19),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back, color: Colors.black87,)
                    ),
                    Row(
                      children: [
                        IconButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            icon: Icon(Icons.filter_alt_off, color: Colors.red,)
                        ),
                        IconButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            icon: Icon(Icons.search, color: Colors.white,)
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          Expanded(
            child: ListView.builder(
              itemCount: travelList.length,
                itemBuilder: (context,index){
                  return Stack(
                    children: [
                      Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                        color: Colors.white,


                      ),
                        margin: EdgeInsets.all(20),
                        width: double.infinity,
                        height: 170,
                        child: Column(
                          children: [

                            Expanded(
                              child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      ClipRRect(
                                          borderRadius: BorderRadius.circular(20),
                                          child: travelList[index].imgurl,

                                      ),
                                     
                                      Text(' ${travelList[index].decription}', style: TextStyle(
                                      ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Text(' 30')
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                     ]
                  );
                },
            ),
          )
        ],
      ),
    );
  }
}

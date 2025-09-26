import 'package:flutter/material.dart';
import 'package:travel_ui/model/travel.dart';

import '../model/icons.dart';
import 'destionation.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Travel> travelList =[
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img1.jpg')),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img2.jpg')),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img3.jpg')),
    Travel(title: "welcome", decription: 'here is well', imgurl: Image.asset('assets/images/img4.jpg')),
  ];

  List <IconsList> iconList = [
    IconsList(icon: Icons.airplane_ticket),
    IconsList(icon: Icons.bike_scooter_outlined),
    IconsList(icon: Icons.run_circle_outlined),
    IconsList(icon: Icons.bed_outlined),
  ];


int _currentIndex =0;

  int _selectedIcons=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Travel'),centerTitle: true, backgroundColor: Colors.blue,),
      body: Container(
        margin: EdgeInsets.all(20.1),
        child: Column(
          children: [
            Text("welcome in Travel app",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30
              ),
            ),
           SizedBox(
             height: 40,
             width: double.infinity,
             child:  _listOfIcons(),
           ),
        SizedBox(height: 8,),
            SizedBox(
            child:MyDestionatePage() ,
            ),

        ]
        ),
      ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (val){
            setState(() {
              _currentIndex =val;
            });
          },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_off_outlined),
            label: 'profile',
          ),
        ]
    ),
    );
  }
  Widget _listOfIcons(){
    return ListView.builder(
      scrollDirection: Axis.horizontal,
        itemCount: iconList.length,
        itemBuilder: (context,index){
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              Container(
                // color: Colors.green,
                margin: EdgeInsets.only(left: 20),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
              color: _selectedIcons == index?  Colors.lightBlueAccent: Colors.grey,
                  borderRadius: BorderRadius.circular(30.2)
                ),
                child: GestureDetector(
                  onTap: (){
                    setState(() {
                      _selectedIcons = index;
                    });
                    print(_selectedIcons);
                  },
                  child: Icon(iconList[index].icon,
                    size: 30,
                  ),
                ),
              ),

            ],
          );
        }
    );

  }
}



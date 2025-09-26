import 'package:flutter/material.dart';

import '../model/Animal.dart';
class MyListsAnimals extends StatefulWidget {
  const MyListsAnimals({super.key});

  @override
  State<MyListsAnimals> createState() => _MyListsAnimalsState();
}

class _MyListsAnimalsState extends State<MyListsAnimals> {
  @override
  Widget build(BuildContext context) {
    return ListView.custom(
      physics: BouncingScrollPhysics(),
        childrenDelegate: SliverChildBuilderDelegate(

          childCount: MyAnimal.length,
            (BuildContext context, int index){
              return ListTile(
                leading: CircleAvatar(
                  radius: 30,
                  child: Text(MyAnimal[index].title[0].toUpperCase()),
                  
                ),
                title: Text('${MyAnimal[index].title}'),
                subtitle: Text('${MyAnimal[index].content}'),
              );
            }
        )
    ) ;
  }
}

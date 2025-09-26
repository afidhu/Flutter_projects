import 'package:flutter/material.dart';
import 'package:forms/model/todo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final List<Todo>  myTodo =[
    Todo(title: "Flutter", content: "Learn Flutter Form", priolity: "43"),
    Todo(title: "From", content: "stratch", priolity: "79"),
    Todo(title: "title2", content: "well come2", priolity: "79"),
    Todo(title: "title2", content: "well come2", priolity: "79"),
    Todo(title: "title2", content: "well come2", priolity: "79"),
    Todo(title: "title2", content: "well come2", priolity: "79"),
    Todo(title: "title2", content: "well come2", priolity: "79"),
    Todo(title: "title2", content: "well come2", priolity: "79"),
  ];

  var _selectItem;


 final TextEditingController _numberController= TextEditingController();
  var _num='';

  void _getData(){
    setState(() {
      _num= _numberController.text;
    });
  }
  final globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue,
            title: Text('Forms App'),
            centerTitle: true,
          ),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              itemCount: myTodo.length,
                itemBuilder: (content, index){
                return Container(
                  color: Colors.purple,
                  padding: EdgeInsets.all(10.2),
                  margin: EdgeInsets.all(10.2),
                  child: Text(myTodo[index].title),
                );
                }
            ),
          ),

        Expanded(
          child: Column(
            children: [
              TextField(
                controller: _numberController,
                keyboardType: TextInputType.number,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'enter title',
                  enabledBorder: OutlineInputBorder()
                ),
                onChanged: (val){
                  setState(() {
                    // _num=val;
                  });
                },
              ),
              SizedBox(height: 5,),
              FilledButton(
                  onPressed: _getData,
                  child: Text('Print')
              ),
              Text('your Phone num is: $_num'),

              Expanded(
                child: Form(
                  key: globalKey,
                    child: Column(
                      children: [
                        TextFormField(
                          // obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'enter name',
                             // enabledBorder: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.grey,
                            // border: OutlineInputBorder(),
                              border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(color: Colors.grey)
                            )
                          ),
                          validator: (val){
                            if(val == null || val.isEmpty){
                              return 'Name is required';
                            }
                            return null;
                          },
                        ),TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            iconColor: Colors.orange,
                            hintText: 'enter email'
                          ),
                          validator: (value){
                            if(value == null || value.isEmpty){
                              return 'email is required';
                            }
                            return null;
                          },

                        ),


                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.2),
                            )
                          ),
                            onPressed: (){
                              globalKey.currentState!.validate();
                            },
                            child: Text('Add')
                        ),

                        DropdownButtonFormField(
              
                          decoration: InputDecoration(
                            hintText: 'select Item',
                            // label: Text('Select Item'),
                          ),
                            // value: _selectItem,
                            items: myTodo.map((item){
                              return DropdownMenuItem(
                                value: item.title,
                                  child: Text('${item.title}')
                              );
                            }).toList(),
                            onChanged: (val){
                                setState(() {
                                  _selectItem =val;
                                });
                            }
                        )
                      ],

                    )
                ),
              )
            ],
          ),
        )
        ],
      ),
    );
  }
}

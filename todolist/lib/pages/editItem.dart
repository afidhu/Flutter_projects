import 'package:flutter/material.dart';

class EditItem extends StatefulWidget {
  final  postId;
  const EditItem({super.key, this.postId});

  @override
  State<EditItem> createState() => _EditItemState();
}

class _EditItemState extends State<EditItem> {

  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerPrice =TextEditingController();
  TextEditingController controllerContent =TextEditingController();

  void _editPost(){
   setState(() {
     controllerTitle.text ='${widget.postId}';
   });
  }

  @override
  void initState(){
    super.initState();
    _editPost();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Edit item'),
        centerTitle: true,
      ),

      body: Container(
        padding: EdgeInsets.all(30),
        margin: EdgeInsets.fromLTRB(2, 2, 2, 9),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controllerTitle,
                  decoration: InputDecoration(
                      // labelText: 'title',
                      hintText: 'enter title'
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
        
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 90,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  maxLength: 100,
                  keyboardType: TextInputType.multiline,
                  maxLines: 150,
                  minLines: 15,
                  decoration: InputDecoration(
                      maintainHintSize:true,
        
                  ),
                ),
              ),
            ),
        
            SizedBox(
              child: Container(
                width: 300,
                padding: EdgeInsets.all(2),
                margin: EdgeInsets.fromLTRB(2, 10, 2, 10),
                decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(30.2)
                ),
                child: IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.add)
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

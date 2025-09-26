import 'package:flutter/material.dart';
import 'package:posts_project/models/postsModel.dart';
import '../services/postsService.dart';
import 'add.dart';
import 'edit.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final ApiPosts apiPost =ApiPosts();

  @override
  void initState() {
    super.initState();
    _allPosts();
  }

  List <Posts> posts=[];
  bool isLoading=true;

void _allPosts() async{
  try {
    List <Posts> myPosts = await apiPost.getPosts();
  setState(() {
    posts =myPosts;
  });

  }
  catch(e){
    print('there is error at $e');
  }
}

void _editPost(var id){
  Navigator.push(context,
      MaterialPageRoute(
          builder: (context)=>EditScreen(postId:id),
      )
  ).then((onValue)=>_allPosts());
}


void _deletepost(var id) async{
  bool success = await apiPost.deletePost(id);

  if(success){
    _showSuccessMessage('Success to delete');
    _allPosts();
  }
  else{
    _showErrorMessage('error to Delete');
  }
}

void _showSuccessMessage(String smg){
  var message = SnackBar(
      content: Center(child: Text(smg, style: TextStyle(color: Colors.green),),)
  );

  ScaffoldMessenger.of(context).showSnackBar(message);
}

  void _showErrorMessage(String smg){
    var message = SnackBar(
        content: Center(child: Text(smg, style: TextStyle(color: Colors.green),),)
    );

    ScaffoldMessenger.of(context).showSnackBar(message);
  }

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Posts App'),
        centerTitle: true,
      ),
      body: Column(
        children: [

          Expanded(
               child: SizedBox(
                 height: 400,
                 child: ListView.builder(
                   physics: BouncingScrollPhysics(),
                  itemCount:posts.length,
                    itemBuilder: (context, int index){
                      return ListTile(
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundImage: posts[index].file != null
                              ? NetworkImage(posts[index].file!)
                              : NetworkImage('https://thumbs.dreamstime.com/z/no-image-icon-vector-available-picture-symbol-isolated-white-background-suitable-user-interface-element-205805243.jpg?ct=jpeg'),
                          backgroundColor: Colors.grey[200],),
                        title: Text('${posts[index].title}'),
                        subtitle: Text('${posts[index].price}'),
                        trailing: PopupMenuButton(

                          onSelected:(value) {
                            if(value == 'edit'){
                              _editPost(posts[index].id);
                            }else if(value == 'delete'){
                              _deletepost(posts[index].id);
                            }
                          },
                            itemBuilder: (context){
                              return[
                                PopupMenuItem(
                                  value: 'edit',
                                    child: Icon(Icons.edit)
                                ),
                                PopupMenuItem(
                                    value: 'delete',
                                    child: Icon(Icons.delete)
                                ),
                              ];
                            }
                        ),
                      );
                    }
                    ),
               ),
             ),

          
          Container(
            margin: EdgeInsets.fromLTRB(1, 2, 2, 60),
            child: SizedBox(
              height: 80,
              width: 80,
              child: FloatingActionButton(
                backgroundColor: Colors.green,
                  onPressed: (){
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>AddScreen())
                  ).then((onValue)=>_allPosts());
                  },
                  child: Icon(Icons.add_circle)
              ),
            ),
          )
        ],
      ),
    );
  }
}

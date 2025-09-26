import 'package:blogs_app/serviceApi/allApiUrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/commentcontroller.dart';
import '../controller/postcontroller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PostController controller = Get.put(PostController());
  CommentController commentController = Get.put(CommentController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Container(
        margin: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(
              height: 90,
              child: Container(
                child: TextField(
                  cursorRadius: Radius.circular(30),
                  decoration: InputDecoration(
                    hintText: 'Search blogs',
                    suffix: GestureDetector(
                      child: Icon(Icons.search, color: Colors.black),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                child: RefreshIndicator(
                  onRefresh: () async {},
                  child: Obx(
                    () => controller.isloading.value
                        ? Center(child: CircularProgressIndicator())
                        : RefreshIndicator(
                          color:Colors.purple ,
                            elevation: 10,
                            onRefresh: () async {
                              controller.getAllpost();
                            },
                            child: ListView.builder(
                              physics: BouncingScrollPhysics(),
                              itemCount: controller.posts.length,
                              itemBuilder: (context, index) {
                                var data = controller.posts[index];
                                return Container(
                                  margin: EdgeInsets.all(10),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        height: 200,
                                        child: Container(
                                          width: 150,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade50,
                                          ),
                                          child: Image.network(
                                            '${ApiUrls.imageUlr}/${data.image}',
                                          ),
                                        ),
                                      ),

                                      SizedBox(
                                        height: 200,
                                        child: Container(
                                          width: 150,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            color: Colors.black38,
                                          ),
                                          child: Column(
                                            children: [
                                              // Text('${data.createdAt?.toIso8601String()}'),
                                              Text('${data.createdAt}'),
                                              Text(
                                                '${data.title}',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20,
                                                ),
                                              ),
                                              Container(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  spacing: 5,
                                                  children: [
                                                    Text('20k'),

                                                      GestureDetector(
                                                        onTap: () async {
                                                          commentController
                                                              .getAllComment(
                                                                '${data.id}',
                                                              );
                                                          Get.bottomSheet(
                                                            Obx(
                                                              () => SizedBox(
                                                                child: Container(
                                                                  margin: EdgeInsets.all(10),
                                                                  color: Colors.white,
                                                                  child: Column(
                                                                    children: [
                                                                      Container(
                                                                        width: double.infinity,
                                                                        margin:
                                                                        EdgeInsets.all(
                                                                          5,
                                                                        ),
                                                                        decoration: BoxDecoration(
                                                                          color: Colors
                                                                              .white,
                                                                          borderRadius: BorderRadius.only(
                                                                            topLeft:
                                                                            Radius.circular(
                                                                              10,
                                                                            ),
                                                                            topRight:
                                                                            Radius.circular(
                                                                              10,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        child: Container(
                                                                          margin:
                                                                          EdgeInsets.all(
                                                                            10,
                                                                          ),
                                                                          child: TextField(
                                                                            controller:
                                                                            commentController.controllerComment,
                                                                            maxLength:
                                                                            100,
                                                                            decoration: InputDecoration(
                                                                              hintText:
                                                                              'Comment now',
                                                                              suffix: ElevatedButton(
                                                                                onPressed: () {
                                                                                  commentController.makeComment(
                                                                                    '${data.id}',
                                                                                  );
                                                                                },
                                                                                style: ButtonStyle(
                                                                                  backgroundColor: WidgetStatePropertyAll(
                                                                                    Colors.cyan,
                                                                                  ),
                                                                                ),
                                                                                child: Icon(
                                                                                  Icons.send,
                                                                                ),
                                                                              ),
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.circular(
                                                                                  20,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                        Expanded(
                                                                          child: SizedBox(
                                                                            height:Get.height*0.14,
                                                                            width: double.infinity,
                                                                            child: Scrollbar(
                                                                              radius: Radius.circular(20),
                                                                              interactive: true,
                                                                              thickness: 10,
                                                                              thumbVisibility: true,
                                                                              child: Expanded(
                                                                                child: ListView.builder(
                                                                                  itemCount: commentController
                                                                                      .comments
                                                                                      .length,
                                                                                  shrinkWrap:
                                                                                  true,
                                                                                  itemBuilder:
                                                                                      (
                                                                                      context,
                                                                                      index,
                                                                                      ) {
                                                                                    var data = commentController.comments[index];
                                                                                    return Container(
                                                                                      width: double.infinity,

                                                                                      child: ListTile(
                                                                                        title: Text(
                                                                                          '${data.comment}',
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),

                                                                    ],
                                                                  ),

                                                              )
                                                            ),
                                                          ),
                                                          );
                                                        },
                                                        child: Icon(
                                                          Icons.comment,
                                                        ),
                                                      ),

                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: controller.addButton,
              child: Icon(Icons.add_circle),
      ),
    );
  }
}

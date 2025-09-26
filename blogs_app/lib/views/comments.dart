import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/commentcontroller.dart';

class CommentsList extends StatefulWidget {
  const CommentsList({super.key});

  @override
  State<CommentsList> createState() => _CommentsListState();
}

class _CommentsListState extends State<CommentsList> {
  CommentController commentController = Get.put(CommentController());
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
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
    );
  }
}


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/postsModel.dart';
import '../service/apiservice.dart';

class PostController extends GetxController {
  ApiService apiService = ApiService();

  TextEditingController controllerTitle = TextEditingController();
  TextEditingController controllerPrice = TextEditingController();
  TextEditingController controllerContent = TextEditingController();
  var isLoading = false.obs;

  // List<Posts> allPost=[].obs as List<Posts> ;
  // final allPost = <Posts>[].obs;
  // final posts = <Posts>[].obs;
  RxList allPost = <Posts>[].obs;

  // RxList allPost =[].obs;
  // final isAdded =false.obs;
  // var post =Posts().obs;
  RxBool isAdded = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getPostControl();
  }

  void getPostControl() async {
    isLoading.value = true;
    try {
      final results = await apiService.getPost();
      allPost.assignAll(results);
      Get.snackbar('success', 'Data are got', backgroundColor: Colors.black87,
          colorText: Colors.white);
    } catch (e) {
      print("error to get data at : $e");
      isLoading.value = true;
    }
    finally {
      isLoading.value = false;
    }
  }

  //////////here Add data controller
  void addDataControl() async {
    try {
      Posts postAdded = Posts(
        title: controllerTitle.text,
        price: controllerPrice.text,
        content: controllerContent.text,
        file: ' controllerFile',
      );
      bool results = await apiService.addPost(postAdded);
      if (results) {
        Get.snackbar('success', 'Data added', backgroundColor: Colors.black87,
            colorText: Colors.white);
        isAdded.value = true;
        getPostControl();
        // print('success full data added ');
      }
    } catch (e) {
      print("fail ");
      Get.bottomSheet(Container(width: 100,
        height: 100,
        color: Colors.white,
        child: Center(child: Text('error to add data :$e'),),));
      isAdded.value = false;
    }
    finally {
      isAdded.value = true;
    }
  }

  void deleteItem(id) async {
    try {
      bool success = await apiService.apiDeleteItem(id);
      if (success) {
        getPostControl();
        Get.bottomSheet(
            backgroundColor: Colors.white,
            SizedBox(
              width: Get.width,
              height: Get.height * .1,
              child: Center(
                child: Text('Success Deleted'),
              ),
            )
        );
        print('delete');
      }
      else {
        print("not delete");
      }
    } catch (e) {
      print('error AT : $e');
    } finally {}
  }

  ///get item py id
  var postItem = Posts().obs;

  //     RxMap postItem ={}.obs;
  RxBool isSinglleData = true.obs;

  // var postItem;



  void getItemById(id) async {
    try {
      var posts = await ApiService().getItmeOne(id);
      postItem.value = posts;
      isSinglleData.value = false;
      controllerTitle.text = posts.title!;
      controllerPrice.text = posts.price!;
      controllerContent.text = posts.content!;
    } catch (e) {
      isSinglleData.value = false;
    } finally {
      isSinglleData.value = false;
    }
  }

  void UpdateData(id) async {
    try {
      Posts post =Posts(
        title: controllerTitle.text,
        price: controllerPrice.text,
        content: controllerContent.text,
        file: '',
      );
      bool success = await ApiService().updateItem(post, id);
      if(success){
        getPostControl();
        Get.back();
        print('success  Update');
        print("data posted are ${post.price}");
      }else {
        print('fail to update');
      }
    } catch (e) {
      print('error at :$e');
    } finally {

    }
  }
}
import 'dart:convert';

import 'package:blogs_app/model/postmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

import '../serviceApi/allApiUrl.dart';

class PostController extends GetxController{

  TextEditingController controllerTitle =TextEditingController();
  TextEditingController controllerDescription =TextEditingController();
  // TextEditingController controllerImage =TextEditingController();

  var controllerImage =''.obs;

  RxBool isUploaded =false.obs;
  var  file_name =''.obs;

  Future uploadFile() async{
    isUploaded.value =true;
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any
    );

    if (result != null) {
      PlatformFile file = result.files.first;
      print("file name is ${ file.name}");

      file_name.value="${ file.name}";
      print("file path ${file.path}");
      print("file size ${file.size}");
      isUploaded.value = false;
      controllerImage.value ="${file.path}";
    }
  }


  Future<bool> postHandle() async {
    try {
      var uri = Uri.parse(ApiUrls.posts);

      var request = http.MultipartRequest('POST', uri);

      // Add text fields
      request.fields['title'] = controllerTitle.text;
      request.fields['description'] = controllerDescription.text;
      request.fields['category_id'] = '7';

      // Add file if selected
      if (controllerImage.value.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath(
          'image', // key must match Laravel field name
          controllerImage.value,
        ));
      }

      // Send request
      var response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        var respStr = await response.stream.bytesToString();

        controllerDescription.clear();
        controllerTitle.clear();
        controllerImage.value='';
        file_name.value ='';

        getAllpost();
        Get.back();

        print('Data uploaded: $respStr');
        return true;
      } else {
        Get.back();
        controllerDescription.clear();
        controllerTitle.clear();
        controllerImage.value='';
        file_name.value ='';
        Get.snackbar('Fail', 'posting Fail please, try again',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.black,
          colorText: Colors.white,
          padding: EdgeInsets.all(10),
          maxWidth: double.infinity,
          animationDuration: Duration(milliseconds: 200),
          backgroundGradient: LinearGradient(
            colors: [Colors.red, Colors.blue, Colors.green],
          ),
        );
        print('Error uploading data: ${response.reasonPhrase}');
        return false;
      }
    } catch (e) {
      print('Exception: $e');
      return false;
    }
  }




  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getAllpost();
  }

  RxBool isloading =false.obs;
   var posts =<Posts>[].obs;
  Future<List<Posts>> getAllpost() async{
    try{
      isloading.value =true;
      final url =Uri.parse(ApiUrls.posts);

      var response =await http.get(url);
      if (response.statusCode ==200){
        var jsonMappdata =jsonDecode(response.body);
        var jsonList =jsonMappdata['data'] as List;
       var  postsList =jsonList.map((json)=>Posts.fromJson(json)).toList();
        posts.assignAll(postsList);
        return postsList;
      }
      else{
        isloading.value=true;
        return [];
      }
    } catch(e){
      throw Exception('errror ro get data at : $e');
    } finally{
      isloading.value =false;
    }
  }

////////addPost Btn

void addButton(){
    Get.defaultDialog(
      radius: 1,
      contentPadding: EdgeInsets.all(20),
       title: 'Add Post',
      backgroundColor: Colors.white,
      content: Container(
        width: double.infinity,
        child: Column(
          children: [
            TextField(
              controller: controllerTitle,
              decoration: InputDecoration(
                hintText: 'Enter title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 5,),
            TextField(
              controller: controllerDescription,
              decoration: InputDecoration(

                  hintText: 'Enter description',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)
                  )
              ),
            ),

            MaterialButton(
                onPressed: uploadFile,

              child:Obx(()=>  Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width:100,
                    child: Expanded(
                      child: Container(
                          color: Colors.green,
                          child: Text('Upload file',style: TextStyle(color: Colors.black, fontSize: 20),)),
                    ),
                  ),
                 file_name.value.isEmpty?Text('')  : Icon(Icons.file_open),
                ],
              )
              )
            )

          ],
        ),
      ),
        cancel: TextButton(
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Colors.red)
          ),
            onPressed: (){
              Get.back();
            },
            child: Text('cancel', style: TextStyle(color: Colors.white, fontSize: 20),),
        ),
      confirm:Obx(()=> TextButton(
          style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.green)
          ),
          onPressed: postHandle,
          child: isUploaded.value?  Center(child: CircularProgressIndicator()): Text('Submit',style: TextStyle(color: Colors.white, fontSize: 20),)
      )
      ),
    );
}

}
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class FileUpload extends StatefulWidget {
  const FileUpload({super.key});

  @override
  State<FileUpload> createState() => _FileUploadState();
}



 Future uploadFile() async{
   FilePickerResult? result = await FilePicker.platform.pickFiles(
     allowMultiple: true,
     type: FileType.any
   );

   if (result != null) {
     PlatformFile file = result.files.first;
     print("file name is ${ file.name}");
     print("file path ${file.path}");
     print("file size ${file.size}");
   }
   }




class _FileUploadState extends State<FileUpload> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            MaterialButton(
                onPressed: uploadFile,
              color: Colors.cyan,
              child: Icon(Icons.upload),
            )
          ],
        ),
      ),
    );

  }
}

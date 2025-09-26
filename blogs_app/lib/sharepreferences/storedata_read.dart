import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharePreference extends StatefulWidget {
  const SharePreference({super.key});

  @override
  State<SharePreference> createState() => _SharePreferenceState();
}

class _SharePreferenceState extends State<SharePreference> {
  var count = 0.obs;

  bool ischecked =false;
  @override
  void initState() {
    super.initState();
    loadCounter(); // Load saved counter when widget initializes
  }

  void loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    final int? savedCount = prefs.getInt('counter');
    if (savedCount != null) {
      count.value = savedCount;
    }
  }

  void increment() async {
    count.value++; // Increment the value
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('counter', count.value); // Save updated value
    print('Saved counter: ${count.value}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shared Preferences Example")),
      body: Center(
        child: Obx(() => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Counter: ${count.value}",
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            FloatingActionButton(
              onPressed: increment,
              child: Icon(Icons.add),
            ),
            CheckboxListTile(
              title: Text('Male'),
                value: ischecked,
                onChanged: (val){
                setState(() {
                  if(ischecked){
                    ischecked = val!;
                  }
                  else{
                    ischecked = val!;
                  }
                  print(ischecked);
                });
                }
            )
          ],
        )),
      ),
    );
  }
}

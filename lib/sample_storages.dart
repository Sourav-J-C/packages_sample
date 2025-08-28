import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SampleStorages extends StatefulWidget {
  const SampleStorages({super.key});

  @override
  State<SampleStorages> createState() => _SampleStoragesState();
}

class _SampleStoragesState extends State<SampleStorages> {
  TextEditingController nameController = TextEditingController();
  String? savedName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(), hintText: "enter name"),
              ),
              ElevatedButton(onPressed: () {}, child: Text("save")),
              Text(
                'stored data => $savedName',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              ElevatedButton(
                  onPressed: () async {
                    final SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    String? savedName = prefs.getString("name");
                    setState(() {});
                    print(savedName);
                    if (nameController.text.isNotEmpty) {
                      await prefs.setString("name", nameController.text);
                    }
                  },
                  child: Text("get")),
            ],
          ),
        ),
      ),
    );
  }
}

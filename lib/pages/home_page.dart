import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MaterialButton(
                onPressed: () {
                  final box = Hive.box("test");
                  box.put("name", "Nazi");
                  box.put("age", 20);
                },
                color: Colors.blueGrey,
                child: Text("Write"),
              ),
              MaterialButton(
                onPressed: () {
                  final box = Hive.box("test");
                  box.get("name");
                  box.get("age");
                },
                color: Colors.blueGrey,
                child: Text("read"),
              ),
              MaterialButton(
                onPressed: () {
                  final box = Hive.box("test");
                  box.delete("age");
                },
                color: Colors.blueGrey,
                child: Text("delete"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

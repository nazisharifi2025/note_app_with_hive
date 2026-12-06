import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/pages/create_note.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!.homePage;
    return Scaffold(
      appBar: AppBar(title: Text(l10n)),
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
                  String UserName = box.get("name");
                  print(UserName);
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateNote()),
          );
        },
        child: Icon(Icons.add_outlined),
      ),
    );
  }
}

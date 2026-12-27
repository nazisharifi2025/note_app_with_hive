import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';
import 'package:note_app_with_hive/pages/create_note.dart';
import 'package:note_app_with_hive/pages/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final box = Hive.box<Note>("notes");
  late List<Note> allNotes;
  @override
  void initState() {
    super.initState();
    setState(() {
      allNotes = box.values.toList();
    });
  }

  int itemsParRow = 2;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple,
        title: Text(l10n!.homePageappBar),
      ),
      drawer: Drawer(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [DrawerHeader(child: Text(l10n.drowerHeader))],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ListTile(
                  title: Text(l10n.drowerHome),
                  leading: Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.drowerCreate),
                  leading: Icon(Icons.note_add),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.drowerManage),
                  leading: Icon(Icons.manage_accounts_rounded),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.drowerTheme),
                  leading: Icon(Icons.sunny),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 8),
                PopupMenuButton(
                  onSelected: (value) {
                    context.read<ThemeProvider>().toggleTheme(value);
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(value: "dark", child: Text("Dark")),
                    PopupMenuItem(value: "light", child: Text("Light")),
                  ],
                  child: ListTile(
                    title: Text(l10n.drowerTheme),
                    leading: Icon(Icons.dark_mode_outlined),
                  ),
                ),
                ListTile(
                  title: Text(l10n.drowerLanguage),
                  leading: Icon(Icons.language),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 8),
                SizedBox(height: 8),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.homePageTitle,
              style: TextStyle(
                fontSize: 20,
                overflow: TextOverflow.ellipsis,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(l10n.homePageDescription),
            SizedBox(height: 25),
            Expanded(
              child: GridView.builder(
                itemCount: allNotes.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisExtent: 120,
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemBuilder: ((context, index) {
                  final currentNote = allNotes[index];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentNote.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            currentNote.Content,
                            style: TextStyle(
                              overflow: TextOverflow.ellipsis,
                              color: Colors.grey.shade200,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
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

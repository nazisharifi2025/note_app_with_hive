import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';

class CreateNote extends StatefulWidget {
  const CreateNote({super.key});

  @override
  State<StatefulWidget> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();
  void HandelSave() {
    if (_formKey.currentState!.validate()) {
      final Box = Hive.box<Note>("notes");
      Box.add(
        Note(title: title.text, Content: content.text, Compleated: false),
      );
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("a note added seccesffuli")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n!.createNoteAppbar),
        actions: [
          MaterialButton(
            onPressed: () {
              HandelSave();
            },
            child: Icon(Icons.check),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
          child: Column(
            children: [
              Container(
                color: Colors.white,
                padding: EdgeInsets.all(12),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: title,
                        decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(),
                          hintText: l10n.createNoteTitle,
                        ),
                        validator: (value) {
                          if (value!.isEmpty && value.isEmpty) {
                            return "title is Required";
                          }
                          if (value.length < 3) {
                            return "title mast be at lest 4 Chars";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        height: 300,
                        child: TextFormField(
                          controller: content,
                          expands: true,
                          minLines: null,
                          maxLines: null,
                          textAlignVertical: TextAlignVertical.top,
                          decoration: InputDecoration(
                            hintText: l10n.createNoteContent,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      // TextFormField(
                      //   controller: content,

                      //   minLines: 5,
                      //   maxLines: 10,
                      //   //  expands: true,
                      //   // maxLength: null,
                      //   // minLines: null,
                      //   decoration: InputDecoration(
                      //     enabledBorder: UnderlineInputBorder(),
                      //     hintText: l10n.createNoteContent,
                      //   ),
                      //   validator: (value) {
                      //     if (value!.length == 0 && value.isEmpty) {
                      //       return "Content is Required";
                      //     }
                      //     if (value.length < 3) {
                      //       return "Content Mast be At leat 3 Chars";
                      //     }
                      //   },
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

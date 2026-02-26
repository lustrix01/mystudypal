import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/note.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final TextEditingController title = TextEditingController();
  final TextEditingController content = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var box = Hive.box("notes");

    return Scaffold(
      appBar: AppBar(title: const Text("Add Note")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: content,
              maxLines: 5,
              decoration: const InputDecoration(labelText: "Content"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (title.text.isEmpty || content.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill all fields")),
                  );

                  return;
                }

                Note note = Note(
                  title: title.text,
                  content: content.text,
                  tag: "General",
                  color: 0xffffffff,
                );

                box.add(note.toMap());

                Navigator.pop(context);
              },

              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}

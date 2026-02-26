import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/note.dart';
import 'add_note_screen.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var box = Hive.box("notes");

    return Scaffold(
      appBar: AppBar(title: const Text("MyStudyPal Notes")),

      body: ValueListenableBuilder(
        valueListenable: box.listenable(),

        builder: (context, box, _) {
          if (box.isEmpty) {
            return const Center(child: Text("No Notes"));
          }

          return ListView.builder(
            itemCount: box.length,

            itemBuilder: (c, i) {
              var data = Note.fromMap(Map<String, dynamic>.from(box.getAt(i)));

              return Card(
                child: ListTile(
                  title: Text(data.title),

                  subtitle: Text(data.content),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      box.deleteAt(i);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => AddNoteScreen()),
          );
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}

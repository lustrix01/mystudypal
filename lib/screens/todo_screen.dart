import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoState();
}

class _TodoState extends State<TodoScreen> {
  TextEditingController task = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var box = Hive.box("todos");

    return Scaffold(
      appBar: AppBar(title: const Text("MyStudyPal Todo")),

      body: ValueListenableBuilder(
        valueListenable: box.listenable(),

        builder: (c, box, _) {
          return ListView.builder(
            itemCount: box.length,

            itemBuilder: (c, i) {
              var data = Todo.fromMap(Map<String, dynamic>.from(box.getAt(i)));

              return CheckboxListTile(
                value: data.done,

                title: Text(data.title),

                onChanged: (v) {
                  data.done = v!;

                  box.putAt(i, data.toMap());
                },
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () {
          showDialog(
            context: context,

            builder: (c) {
              return AlertDialog(
                title: const Text("New Task"),

                content: TextField(controller: task),

                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Todo t = Todo(
                        title: task.text,
                        category: "General",
                        priority: "Low",
                        date: "Today",
                      );

                      box.add(t.toMap());

                      Navigator.pop(context);
                    },

                    child: const Text("Save"),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

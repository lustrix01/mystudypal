import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';

class PdfScreen extends StatelessWidget {
  const PdfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var box = Hive.box("pdfs");

    return Scaffold(
      appBar: AppBar(title: const Text("PDF Reviewers")),

      body: ValueListenableBuilder(
        valueListenable: box.listenable(),

        builder: (c, box, _) {
          return ListView.builder(
            itemCount: box.length,

            itemBuilder: (c, i) {
              return ListTile(title: Text(box.getAt(i)));
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.upload),

        onPressed: () async {
          FilePickerResult? result = await FilePicker.platform.pickFiles();

          if (result != null) {
            box.add(result.files.single.name);
          }
        },
      ),
    );
  }
}

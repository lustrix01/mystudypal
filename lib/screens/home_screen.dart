import 'package:flutter/material.dart';
import 'notes_screen.dart';
import 'todo_screen.dart';
import 'pdf_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  List pages = [NotesScreen(), TodoScreen(), PdfScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,

        onTap: (i) {
          setState(() {
            index = i;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.note), label: "Notes"),

          BottomNavigationBarItem(icon: Icon(Icons.check), label: "Todo"),

          BottomNavigationBarItem(
            icon: Icon(Icons.picture_as_pdf),
            label: "PDF",
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();

  runApp(MyStudyPal());
}

class MyStudyPal extends StatelessWidget {
  const MyStudyPal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MyStudyPal",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomeScreen(),
    );
  }
}

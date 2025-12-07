import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const QasimPhoneApp());
}

class QasimPhoneApp extends StatelessWidget {
  const QasimPhoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qasim Phone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        fontFamily: 'Amiri',
      ),
      home: const HomePage(),
    );
  }
}
/*
الفاتح
 theme: ThemeData(
  brightness: Brightness.light,
  primarySwatch: Colors.teal,
  fontFamily: 'Amiri',
),
*/

/*
الداكن
theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        fontFamily: 'Amiri',
      ),
*/
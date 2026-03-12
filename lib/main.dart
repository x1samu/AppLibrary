import 'package:flutter/material.dart';
import 'views/book_list_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Biblioteca SASH",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.purple[400],
          secondary: Colors.pinkAccent[100],
          surface: Colors.purple[50],
        ),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1.5,
          ),
        ),
      ),
      home: BookListView(),
      debugShowCheckedModeBanner: false,
    );
  } 
}

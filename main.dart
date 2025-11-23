import 'package:flutter/material.dart';
import 'views/list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(FilmesApp());
}

class FilmesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Filmes',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

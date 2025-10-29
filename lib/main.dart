import 'package:flutter/material.dart';
import 'package:my_app/models/question_model.dart';
import './screens/home_screen.dart';
import './models/db_connection.dart';
import './screens/login_screen.dart';
import './screens/quizsoal_screen.dart';

void main() {
  var db = DbConnection();

  db.fetchQuestion();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // can use non-const
    );
  }
}

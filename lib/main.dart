import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/utils/custom_colors.dart';
import 'package:todoapp/controller/provider.dart';
import 'package:todoapp/view/splash.dart';
//import 'package:todoapp/view/splash.dart';

void main() 
{
  runApp(
    ChangeNotifierProvider(
      create: (_) => ToDoProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget 
{
  const MyApp({super.key});

  @override 
  Widget build(BuildContext context) 
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ToDo App',
      color: darkPink,
      
      home:SplashScreen() // Start with SplashScreen
    );
  }
}

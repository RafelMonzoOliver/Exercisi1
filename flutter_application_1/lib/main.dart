import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/home_screen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  int _contador = 0;

  void _incrementar(){
    setState(() {
      _contador++;
    });
  }

  void _reduir(){
    setState(() {
      if(_contador > 0){
        _contador--;
      }
    });
  }

  void _setcero(){
    setState(() {
      _contador = 0;
    });
  }


  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Contador",
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: Scaffold(
        appBar: AppBar(title:Row(children: [
          const Text("Contador"),
          Icon(Icons.alarm),
        ],)
        ),
        body: HomeScreen(),
        
      ),
    );
  }
}
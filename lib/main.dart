// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Randomizer App"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: MyContainer(text: "Salom dunyo"),
      ),
    );
  }
}

class MyContainer extends StatefulWidget {
  const MyContainer({Key? key, required this.text}) : super(key: key);
  final String text;

  @override
  State<MyContainer> createState() => _MyContainerState();
}

class _MyContainerState extends State<MyContainer> {
  int num = 1;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          num = Random().nextInt(10);
        });
      },
      child: Center(
        child: Container(
          alignment: Alignment.center,
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(colors: [Colors.amber, Colors.teal]),
          ),
          child: Text(
            widget.text == "Salom" ? widget.text : num.toString(),
            style: TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
}

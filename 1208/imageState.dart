import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatefulWidget {
  const new({super.key});

  @override
  State<Myapp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Myapp> {
  dynamic path = 'images/cat.jpg';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '이미지 변화 statement',
      home: SafeArea(
        child: Scaffold(
          body: Image.asset(path),
          floatingActionButton: Row(
            children: [
              SizedBox(width: 32),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    path = 'images/cat.jpg';
                  });
                },
                child: Icon(Icons.arrow_back),
              ),
              Spacer(),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    path = 'images/dog.jpg';
                  });
                },
                child: Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

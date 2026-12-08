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
  List<String> path = [
    'images/cat.jpg',
    'images/dog.jpg',
    'images/duck.jpg',
    'images/lion.jpg',
  ];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '이미지 변화 statement',
      home: SafeArea(
        child: Scaffold(
          body: Image.asset(path[index]),
          floatingActionButton: Row(
            children: [
              SizedBox(width: 32),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (index == 0) {
                      index = 0;
                    } else {
                      index--;
                    }
                  });
                },
                child: Icon(Icons.arrow_back),
              ),
              Spacer(),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (index >= path.length - 1) {
                      index = path.length - 1;
                    } else {
                      index++;
                    }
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

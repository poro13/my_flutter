import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: InputPage(),
    );
  }
}


class InputPage extends StatelessWidget {
  final controller = TextEditingController();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('텍스트 필드'),
      ),
      body: Center(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: '이름 입력',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(width: 10,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(
                      name : controller.text
                    ),
                  ),
                );
              },
              child: Text('두번째 페이지로'),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  final String name;
  const new({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('두번째 페이지'),),
      body: Center(
        child: Text('입력 받은 값 : $name'),
      ),
    );
  }
}
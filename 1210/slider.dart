
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: InputPage(),
  ));
}

class InputPage extends StatefulWidget {
  const new({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  // 선택된 나이
  double age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Slider 연습'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // 현재 선택값
            Text(
              '나이 : ${age.toInt()}세',
              style: TextStyle(fontSize: 22),
            ),
            Slider(
              value: age,
              min: 10,
              max: 60,
              divisions: 50,
              label: '${age.toInt()}세',
              onChanged: (value){
                setState(() {
                  age = value;
                });
              },
            ),
            SizedBox(),
            FilledButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ResultPage(age: age.toInt()))
                );
              },
              child: Text('전달하기'),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final int age;
  const new({super.key, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('결과페이지'),),
      body: Center(
        child: Text('선택한 나이 : $age세',style: TextStyle(fontSize: 32),),
      ),
    );
  }
}
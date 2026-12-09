
import 'package:demo/1208/page.dart';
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
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> names = const ['홍길동', '임꺽정'];
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('첫번째 화면'),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
                onPressed: (){
                  //두번째 화면으로 이름 전달
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SecondPage(
                        name: names[1],
                      ),
                    ),
                  );
                },
                child: Text('두번째 화면으로...')),
          ],
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  final String name;
  final List<int> ages = const[25, 20];
  const new({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('두 번째 화면'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('전달받은 이름 : $name'),
            SizedBox(height: 10,),
            ElevatedButton(
                onPressed: (){
                  // 세 번째 화면으로 전달하기
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ThirdPage(
                        name: name,
                        age: ages[0],
                      ),
                    ),
                  );
                },
                child: Text('세번째 화면으로 전달..')),
          ],
        )
      ),
    );
  }
}

class ThirdPage extends StatelessWidget {
  final String name;
  final int age;

  const new({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('세번째 페이지'),
      ),
      body: Center(
        child: Text('전달 받은 이름, 나이 : $name, $age'),
      ),
    );
  }
}
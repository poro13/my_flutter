import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page Routes 연습',
      initialRoute: '/home',
      routes: {
        '/home': (context) => HomePage(),
        '/page1': (context) => Page1(),
        '/page2': (context) => Page2(),
        '/page3': (context) => Page3(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Page...')),
      body: Center(
        child: Column(
          children: [
            Text('아래 버튼을 눌러 페이지를 이동하세요.', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: () {
                print('page1로 가기 버튼 클릭됨...');
                Navigator.pushNamed(context, '/page1');
              },
              child: Text('Page1'),
            ),
            SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: () {
                print('page2로 가기 버튼 클릭됨...');
                Navigator.pushNamed(context, '/page2');
              },
              child: Text('Page2'),
            ),
            SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: () {
                print('page3으로 가기 버튼 클릭됨...');
                Navigator.pushNamed(context, '/page3');
              },
              child: Text('Page3'),
            ),
          ],
        ),
      ),
    );
  }
}

class Page1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Page1')
      ),
      body: GestureDetector(
        onTap: (){
          print('홈페이지로 갑니다.');
          Navigator.pop(context);
        },
        child: Image.asset('images/cat.jpg'),
      ),
    );
  }
}

class Page2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Page2')
      ),
      body: GestureDetector(
        onDoubleTap: (){
          print('홈페이지로 갑니다.');
          Navigator.pop(context);
        },
        child: Image.asset('images/dog.jpg'),
      ),
    );
  }
}

class Page3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page3'),
      ),
      body: GestureDetector(
        onLongPress: (){
          print('홈페이지로 갑니다.');
          Navigator.pop(context);
        },
        child: Image.asset('images/duck.jpg'),
      ),
    );
  }
}

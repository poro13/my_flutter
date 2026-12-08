
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
  const new({super.key});

  Future<void> openNaver() async{
    final Uri url = Uri.parse('https://www.naver.com');
    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('링크 처리하기'),
      ),
      body: Column(
        children: [
          TextButton(onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Page1(),),
            );
          }, child: Text('page1로 가기..')),
          SizedBox(height: 10.0,),
          OutlinedButton(onPressed: (){
            openNaver();
          }, child: Text('Naver로 가기..')),
          SizedBox(height: 10.0,),
          GestureDetector(onTap: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Page2(),),
            );
          }, child: Image.asset('images/cat.jpg'),),
        ],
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
        title: Text('Page1 화면입니다.', style: TextStyle(fontSize: 20),),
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
        title: Text('Page2 화면입니다.', style: TextStyle(fontSize: 25),),
      ),
    );
  }
}
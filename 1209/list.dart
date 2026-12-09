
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
      title: 'list',
      home: MyListPage(),
    );
  }
}

class MyListPage extends StatelessWidget {
  new({super.key});

  List<String> items = ['사과', '바나나', '포도', '오렌지'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('과일목록'),
        centerTitle: true,
      ),
      //body: ListView.builder(
      body: ListView.separated(
        itemCount: items.length,
        itemBuilder: (context, index){
          return ListTile(
            title: Text(items[index]),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            color: Colors.grey,
            thickness: 1,
            height: 1,
          );
        },
      ),
    );
  }
}
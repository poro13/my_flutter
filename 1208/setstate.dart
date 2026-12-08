
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var a = 1;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'a : $a',
            style: TextStyle(fontSize: 40),
          ),
        ),
        floatingActionButton: Row(
          children: [
            SizedBox(width: 32,),
            FloatingActionButton(
              onPressed: (){
                setState(() {
                  a--;
                  print(a);
                });
              },
              child: Icon(Icons.remove),
            ),
            Spacer(),
            FloatingActionButton(
              onPressed: (){
                setState(() {
                  a++;
                  print(a);
                });
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

class Fail extends StatelessWidget {
  Fail({super.key});
  var a = 1;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            print(a);
            a++;
          },
          child: Text(a.toString()),
        ),
      ),
    );
  }
}
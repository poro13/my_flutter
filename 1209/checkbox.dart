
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
      home: InputPage(),
    );
  }
}

class InputPage extends StatefulWidget {
  const new({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {

  // 체크상태 저장
  bool isAgree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('체크박스 입력'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                    value: isAgree,
                    onChanged: (value) {
                      setState(() {
                        isAgree = value!;
                      });
                    }
                ),
                Text('개인정보 수집에 동의합니다.'),
                SizedBox(height: 20,),
                // 데이터 전달 버튼
                ElevatedButton(
                    onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultPage(agree : isAgree),
                        ),
                      );
                    },
                    child: Text('전달하기'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final bool agree;
  const new({super.key, required this.agree});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('전달 결과'),),
      body: Center(
        child: Text(agree ? '동의했어요' : '동의하지 않습니다.'),
      ),
    );
  }
}
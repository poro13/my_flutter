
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

  // 선택한 값 저장
  String gender = '남성';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('라디오그룹 입력'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            //RadioGroup
            RadioGroup<String>(
              groupValue: gender,
              onChanged: (value){
                setState(() {
                  gender = value!;
                });
              },
              child: Column(
                children: [
                  RadioListTile<String>(
                    title: Text('남성'),
                    value: '남성',
                  ),
                  // 여성 선택
                  RadioListTile<String>(
                    title: Text('여성'),
                    value: '여성',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            // 데이터 전달
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ResultPage(gender:gender)
                    )
                );
              },
              child: Text('전달'),
            )
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final String gender;
  const new({super.key, required this.gender});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('결과 페이지'),),
      body: Center(
        child: Text('선택한 성별 : $gender', style: TextStyle(fontSize: 24),),
      ),
    );
  }
}
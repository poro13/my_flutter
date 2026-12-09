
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
  // 선택된 값
  String grade = '1학년';

  // 선택 가능한 항목
  final List<String> grades = ['1학년','2학년','3학년','4학년'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('DropdownButton 연습'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            //셀렉트 옵션
            DropdownButton(
              value: grade, // 현재 선택된 값
              isExpanded: true, // 버튼 영역을 가로로 확장
              items: grades.map((item){ // 선택 가능한 항목 목록
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value){ // 선택된 값 변경 시 실행
                setState(() {
                  grade = value!;
                });
              },
            ),
            SizedBox(height: 20,),
            //데이터 전달
            ElevatedButton(
                onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultPage(grade: grade)
                      ),
                  );
                },
                child: Text('전달하기')
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final String grade;
  const new({super.key, required this.grade});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('결과 페이지'),),
      body: Center(
        child: Text('선택한 학년 : $grade', style: TextStyle(fontSize: 24),),
      ),
    );
  }
}
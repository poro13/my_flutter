
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
  // 이름
  TextEditingController controller = TextEditingController();
  // 학년
  String grade = '1학년';
  final List<String> grades = ['1학년','2학년','3학년','4학년'];
  // 성별
  String gender = '남성';
  // 동의여부
  bool isAgree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('오늘 배운거 종합 : TextField, CheckBox, Radio, DropDown',
        style: GoogleFonts.hiMelody(
          fontSize: 40,
          fontWeight: FontWeight.bold
        ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: '이름 입력',
                hintText: '이름을 입력하세요',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20,),
            DropdownButton(
              value: grade,
              isExpanded: true,
              items: grades.map((item){
                    return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item));
                  }
              ).toList(),
              onChanged: (value){
                setState(() {
                  grade = value!;
                });
              },
            ),

            SizedBox(height: 20,),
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
                  RadioListTile<String>(
                    title: Text('여성'),
                    value: '여성',
                  ),
                ],
              ),
            ),

            SizedBox(height: 20,),
            Row(
              children: [
                Checkbox(
                  value: isAgree,
                  onChanged: (value){
                    setState(() {
                      isAgree = value!;
                    });
                  },
                ),
                SizedBox(width: 10,),
                Text('개인정보 수집에 동의합니다.'),
              ],
            ),

            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ResultPage(
                        name: controller.text, grade: grade, gender: gender, agree: isAgree
                      )
                  ),
                );
              },
              child: Text('제출하기'),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final String name;
  final String grade;
  final String gender;
  final bool agree;
  const new({super.key, required this.name,
    required this.grade, required this.gender,
    required this.agree});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('전달 받은 데이터들'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('이름 : $name', style: TextStyle(fontSize: 24),),
            Text('학년 : $grade', style: TextStyle(fontSize: 24),),
            Text('성별 : $gender', style: TextStyle(fontSize: 24),),
            Text('개인정보 동의 여부 : ${agree ? '동의' : '미동의'}',
              style: TextStyle(fontSize: 24),),
          ],
        ),
      ),
    );
  }
}
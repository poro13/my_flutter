
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class Member{
  final String name;
  final String email;
  final String password;
  final String gender;
  final String job;
  final List<String> hobbies;

  Member({
    required this.name,
    required this.email,
    required this.password,
    required this.gender,
    required this.job,
    required this.hobbies
  });
}


class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '회원가입',
      home: JoinPage(),
    );
  }
}

class JoinPage extends StatefulWidget {
  const new({super.key});
  @override
  State<JoinPage> createState() => _JoinPageState();
}

class _JoinPageState extends State<JoinPage> {
  //form 제어
  final _formKey = GlobalKey<FormState>();

  // 입력 데이터
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final pwController = TextEditingController();

  String? gender;
  String job = '학생';

  bool agree = false;

  List<String> hobbies = [];

  // 체크 박스 처리
  void changeHobby(String value, bool checked) {
    setState(() {
      if (checked) {
        hobbies.add(value);
      } else {
        hobbies.remove(value);
      }
    });
  }
  // 가입하기 버튼
  void submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if(gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('성별을 선택하세요.')),
      );
      return;
    }
    if(hobbies.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('취미를 선택하세요')),
      );
      return;
    }
    if (!agree) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('개인정보 수집에 동의해주세요.')),
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>
            ResultPage(
              Member(
              name: nameController.text,
              email: emailController.text,
              password: pwController.text,
              gender: gender!,
              job: job,
              hobbies: hobbies),
            ),
        )
      );
  }

  @override
  void dispose(){
    nameController.dispose();
    emailController.dispose();
    pwController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('회원가입'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              //이름
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: '이름',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return '이름을 입력하세요';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              //이메일
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: '이메일',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if(value == null || !value.contains('@')){
                    return '올바른 이메일 형식이 아닙니다.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              //비밀번호
              TextFormField(
                controller: pwController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: '비밀번호',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if(value == null || value.length < 4){
                    return '비밀번호는 4자 이상 입력하세요.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              //성별(Radio)
              Text('성별'),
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
                    )
                  ],
                ),
              ),
              Divider(),
              // 취미 Checkbox
              Text('취미'),
              CheckboxListTile(
                title: Text('운동'),
                value: hobbies.contains('운동'),
                onChanged: (value){
                  setState(() {
                    changeHobby('운동', value!);
                  });
                },
              ),
              CheckboxListTile(
                title: Text('독서'),
                value: hobbies.contains('독서'),
                onChanged: (value){
                  setState(() {
                    changeHobby('독서', value!);
                  });
                },
              ),
              CheckboxListTile(
                title: Text('여행'),
                value: hobbies.contains('여행'),
                onChanged: (value){
                  setState(() {
                    changeHobby('여행', value!);
                  });
                },
              ),
              Divider(),
              //직업 Dropdown
              DropdownButtonFormField<String>(
                value: job,
                decoration: InputDecoration(
                  labelText: '직업',
                  border: OutlineInputBorder(),
                ),
                items: ['학생', '회사원', '개발자', '기타'].map((item){
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value){
                  setState(() {
                    job = value!;
                  });
                },
              ),
              SizedBox(height: 15,),
              // 개인정보 동의
              CheckboxListTile(
                title: Text('개인정보 수입에 동의합니다.'),
                value: agree,
                onChanged: (value){
                  setState(() {
                    agree = value!;
                  });
                },
              ),
              SizedBox(height: 20,),
              FilledButton(
                onPressed: submitForm,
                  child: Text('가입하기')
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 결과 페이지
class ResultPage extends StatelessWidget {
  final Member member;
  const new(this.member, {super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('회원정보 결과'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('이름 : ${member.name}'),
            SizedBox(height: 10,),
            Text('이메일 : ${member.email}'),
            SizedBox(height: 10,),
            Text('비밀번호 : ********'),
            SizedBox(height: 10,),
            Text('성별 : ${member.gender}'),
            SizedBox(height: 10,),
            Text('직업 : ${member.job}'),
            SizedBox(height: 10,),
            Text('취미 : ${member.hobbies}'),
            SizedBox(height: 30,),
            FilledButton(
              onPressed: (){
                Navigator.pop(context);
              },
              child: Text('이전 페이지'),
            )
          ],
        ),
      ),
    );
  }
}
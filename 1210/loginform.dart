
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
      title: '로그인',
      home: LoginPage(),
    );
  }
}

class Login{
  final String id;
  final String password;
  Login({required this.id, required this.password});
}

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // form 제어
  final _formKey = GlobalKey<FormState>();

  final idController = TextEditingController();
  final pwController = TextEditingController();

  void submitForm(){
    if(!_formKey.currentState!.validate()){
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          Login(
            id: idController.text,
            password: pwController.text,
          )
        ),
      )
    );
  }

  @override
  void dispose(){
    idController.dispose();
    pwController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('로그인폼'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // id
              TextFormField(
                controller: idController,
                decoration: InputDecoration(
                  labelText: '아이디',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return '아이디를 입력하세요';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10,),
              // pw
              TextFormField(
                controller: pwController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: '비밀번호',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if(value == null || value.length < 4){
                    return '비밀번호는 4자리 이상';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30,),
              // 제출 버튼
              FilledButton(
                  onPressed: submitForm,
                  child: Text('로그인')
              )
            ],
          ),
        )
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final Login login;
  const new(this.login, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('로그인 결과'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('아이디 : ${login.id}',style: TextStyle(fontSize: 32),),
              SizedBox(height: 15,),
              Text('비밀번호 : ${login.password}',style: TextStyle(fontSize: 32),),
              SizedBox(height: 15,),
              FilledButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                child: Text('이전 페이지로'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
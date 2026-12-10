
import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyPage(),
    );
  }
}

class MyPage extends StatelessWidget {
  new({super.key});

  final _formKey = GlobalKey<FormState>(); //form에 대한 식별자

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form 연습'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                labelText: '이름',
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return '이름을 입력하세요';
                }
                return null;
              },
            ),
            SizedBox(height: 10.0,),
            ElevatedButton(
                onPressed: (){
                  //입력 폼 검증
                  if(_formKey.currentState!.validate()){
                    print('검증 성공');
                  }
                },
                child: Text('전송')
            ),
          ],
        ),
      ),
    );
  }
}
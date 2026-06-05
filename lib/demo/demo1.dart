import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Demo1Page extends StatefulWidget {
  const Demo1Page({super.key});

  @override
  State<StatefulWidget> createState() => _Demo1PageState();
}

class _Demo1PageState extends State<Demo1Page> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 50),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 50),
                child: Text(
                  '欢迎登录',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              Text('用户名：', style: TextStyle(fontSize: 16)),
              TextFormField(
                decoration: InputDecoration(
                  hintText: '请输入用户名',
                  hintStyle: TextStyle(color: Colors.black38),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black12),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Colors.blue.shade200,
                    ),
                  ),
                ),
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 24),
              Text('密码：', style: TextStyle(fontSize: 16)),
              TextFormField(
                obscureText: true,
                style: TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText: '请输入密码',
                  hintStyle: TextStyle(color: Colors.black38),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black12),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Colors.blue.shade200,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                onPressed: () {
                  context.goNamed('Demo1');
                },
                child: Text('登录', style: TextStyle(color: Colors.white)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      context.pushNamed('Demo3');
                    },
                    child: Text('常见问题'),
                  ),
                  TextButton(
                    onPressed: () {
                      context.pushNamed('Demo4');
                    },
                    child: Text('注册'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

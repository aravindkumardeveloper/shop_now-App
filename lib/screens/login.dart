import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shop_now/Screens/sign.dart';

import 'home.dart';


class LoginScreen extends StatefulWidget{
  @override
  State<LoginScreen>  createState()=> _LoginScreen();
}

class _LoginScreen extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController _username =TextEditingController();
  final TextEditingController _password =TextEditingController();

  @override
  void initState(){
    super.initState();
  }
  Future<void> _login(String username, String password) async {
      try {
        final response = await http.post(
          Uri.parse("http://10.0.2.2:8080/login"),
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode({
            "username": username,
            "password": password,
          }),
        );
        print(response.body);
        print(response.statusCode);
        if (response.statusCode == 200) {
            setState(() {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
            });

    } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Wrong ...')),
          );
      }
      } catch (e) {
        print("Not-Working");
        print(e);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('wrong ...')),
        );
      }
    }


  void showTopMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        margin: const EdgeInsets.all(20.0),
        backgroundColor: Colors.green,
        content: const Text("Welcome, You are successfully entered"),
        leading: const Icon(Icons.info, color: Colors.white),
        actions: <Widget>[
          TextButton(
            onPressed: () =>
                ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
            child:const Text("Dismiss", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final screenSize= MediaQuery.of(context).size.width;
    final requiredSize= screenSize*0.75;

    return Scaffold(
      backgroundColor: Colors.white,
      body:  Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container( margin: EdgeInsets.only(top: 110.0),
                  width: 150.0,
                  height: 120.0,
                  child:Image.asset('assets/images/app_icon.png',fit: BoxFit.cover,),
                )
            ],
            ),
            SizedBox(
              height: 30.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Log In",
                  style: TextStyle(
                    fontSize: 25.0,
                    fontWeight: FontWeight.w600
                  ),
                  )
                ],
              ),

            ),
            Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,
                        child: TextFormField(
                          controller: _username,
                          decoration: InputDecoration(
                            labelText: 'username',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.person),
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Please enter username";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 20.0),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,
                        child: TextFormField(
                          controller: _password,
                          decoration: InputDecoration(
                            labelText: 'password',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.lock),
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Please enter password";
                            } else if (value.length < 8) {
                              return "Password should be more than 8 characters";
                            }
                            return null;
                          },
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right: 50.0, top: 10.0),
                            child:const Text("Forgot Password?"),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.0,),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0xffab4e48),
                            borderRadius: BorderRadius.all(Radius.circular(18.0))
                        ),
                        height: 50.0,
                        width: requiredSize,
                        child: TextButton(
                            onPressed: (){

                              if (formKey.currentState!.validate()) {
                                  final username = _username.text.trim();
                                  final password = _password.text.trim();
                                  _login(username, password);

                              }
                            },
                            child:const Text("Login",
                              style: TextStyle(color: Colors.white,fontSize: 18.0,fontWeight: FontWeight.bold),)
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? "),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>SignInScreen()));
                  }, child: Text("Sign Up",
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 19.0,
                        fontWeight: FontWeight.w500),
                  )
                  )
                ],
            )
        ],
        ),
      );
  }
}

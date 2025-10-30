import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shop_now/Screens/login.dart';

class SignInScreen extends StatefulWidget{
  @override
  State<SignInScreen>  createState()=> _SignScreen();
}

class _SignScreen extends State<SignInScreen>{
  final formKey = GlobalKey<FormState>();

  final TextEditingController _username =TextEditingController();
  final TextEditingController _password =TextEditingController();
  final TextEditingController _confirm =TextEditingController();
  final TextEditingController _role =TextEditingController();

  Future<void> _createUser(String username, String password,String Confirm, String role) async {
    try {
      print("Iam here");
      final response = await http.post(
        Uri.parse("http://10.0.2.2:8080/login/new-user"),
        headers: {
          "Content-Type": "application/json",
        },

        body: jsonEncode({
          "username": username,
          "password": password,
          "confirm": Confirm,
          "role":role
        }),
      );

      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 200) {

        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content:const Text('Wrong ...')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content:const Text("Yes, Wrong")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    final screenSize= MediaQuery.of(context).size.width;
    final requiredSize= screenSize*0.75;
    return Scaffold(
      backgroundColor: Colors.white,
      body:  SizedBox(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container( margin: EdgeInsets.only(top:50.0),
                  width: 150.0,
                  height: 80.0,
                  child: Image.asset('assets/images/app_icon.png',),
                )
              ],
            ),
            SizedBox(
              height: 30.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 const Text("Sign In",
                    style: TextStyle(
                        fontSize: 25.0,
                        fontWeight: FontWeight.w600
                    ),
                  )
                ],
              ),

            ),
            SizedBox(height: 5.0),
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
                      SizedBox(height: 10.0),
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
                      SizedBox(height: 10.0),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,
                        child: TextFormField(
                          controller: _confirm,
                          decoration: InputDecoration(
                            labelText: 'confirm password',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.lock),
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Please enter same password";
                            } else if (value.length < 8) {
                              return "Password should be more than 8 characters";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 10.0),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,
                        child: TextFormField(
                          controller: _role,
                          decoration: InputDecoration(
                            labelText: 'Role',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.code),
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Please enter Role";
                            }
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: EdgeInsets.only(right: 50.0),
                  child: Row(
                    children: [
                      Text("I accept all the"),
                      Text("Terms & Conditions",style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                      )
                    ],
                  )
                ),
              ],
            ),
            SizedBox(height: 5.0,),
            Container(
              decoration: BoxDecoration(
                  color: Color(0xffab4e48),
                  borderRadius: BorderRadius.all(Radius.circular(18.0))
              ),
              height: 42.0,
              width: requiredSize,
              child: TextButton(
                  onPressed: (){
                    if (formKey.currentState!.validate()) {
                      final username = _username.text.trim();
                      final password = _password.text.trim();
                      final Confirm = _confirm.text.trim();
                      final role = _role.text.trim();


                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Sing in...')),
                      );
                      _createUser(username, password, Confirm, role);

                    }
                  },
                  child:const Text("Sign Up",
                    style: TextStyle(color: Colors.white,fontSize: 18.0,fontWeight: FontWeight.bold),)
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account? "),
                TextButton(onPressed: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                }, child:const Text("Log In",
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
      ),
    );


  }
}

import 'package:fitness_app/pages/3forget_password.dart';
import 'package:fitness_app/pages/41_home_page.dart';
import 'package:flutter/material.dart';


class GoogeLogin extends StatefulWidget {
  const GoogeLogin({super.key});

  @override
  State<GoogeLogin> createState() => _GoogleLoginState();
}

class _GoogleLoginState extends State<GoogeLogin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Opacity(
              opacity: 1.0,
              child: Image.asset(
                'assets/gym2.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 100),
                  TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white10,
                      labelText: "Username",
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white10,
                      labelText: "Email",
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  TextField(
                    obscureText: true,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white10,
                      labelText: "Password",
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 150),
                  SizedBox(
                    child:
                    Column(
                      children: [
                        ElevatedButton(
                          onPressed:(){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context)=> HomePage()),
                            );
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(color: Colors.white70),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white12,
                            foregroundColor: Colors.white,
                            fixedSize: const Size.fromHeight(50),
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                              side: BorderSide(color: Colors.white),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 118),
                            textStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        ElevatedButton.icon(
                          icon: Image.asset(
                            'icons/google.jpg',
                            height: 24,
                            width: 24,
                          ),
                          label: Text(
                            "Login with Google",
                            style: TextStyle(color: Colors.white70),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white12,
                            foregroundColor: Colors.white,
                            fixedSize: const Size.fromHeight(50),
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                              side: BorderSide(color: Colors.white),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 50),
                            textStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context)=> HomePage()
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        foregroundColor: Colors.white70,
                        textStyle: TextStyle(fontSize: 16),
                      ),
                      child: Text("Forgot password?"),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context)=>ForgetPassword()),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 40,),
                  Column(
                    children: [
                      Container(
                        child:Row(
                          children: [
                            Text(
                              'By signing up,you agree to our ',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Text(
                              'Terms,Privacy policy, ',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.lightBlue,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        child: Row(
                          children: [
                            Text(
                              'and ',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Text(
                              'Cookie Use',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.lightBlue,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ]
                        )
                      )
                    ],
                  )

                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

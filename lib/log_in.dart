import 'package:flutter/material.dart';
import 'package:section4/Navigation_screen.dart';
// ignore: unused_import
import 'package:section4/screens/homescreen.dart';
import 'package:section4/sign_up.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(), //
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            // الاسم اللي سميتو فوق
            key: formKey,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 35),
                // ignore: avoid_unnecessary_containers
                Image.asset("assets/freed.png", width: 400),
                SizedBox(height: 20),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Email
                    TextFormField(
                      //validate
                      controller: emailController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email),
                        hintText: "Enter Email",
                        labelText: "Email",
                      ),
                      // التحقق
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "please enter your email";
                        }
                        if (!RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
                        ).hasMatch(value)) {
                          return "please enter valid email";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 15),
                    // password
                    TextFormField(
                      controller: passwordController,

                      obscureText: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: Icon(Icons.remove_red_eye),
                        hintText: "Enter Password",
                        labelText: "Password",
                      ),
                      // التحقق
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "please enter your password";
                        }
                        if (value.length < 6) {
                          return " password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forget Password",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 190, 113, 108),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                    // ignore: sized_box_for_whitespace
                    Container(
                      width: double.infinity,
                      height: 70,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            160,
                            74,
                            68,
                          ),
                        ),

                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            Navigator.pushNamed(context, NavigationScreen.id);

                            //2
                            // Navigator.pop(context);
                          }
                          emailController.clear();
                          passwordController.clear();
                        },

                        child: Text(
                          "Log In",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),

                    //
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't Have An Account ?",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignUpScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 190, 113, 108),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ), // النهايه هنا
        ),
      ), // column & PADDING have all app
    );
  }
}

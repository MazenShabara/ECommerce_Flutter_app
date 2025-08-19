import 'package:flutter/material.dart';
import 'package:section4/log_in.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  //
  final keyForm = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordcontoller = TextEditingController();
  final confirmpasscontroler = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordcontoller.clear();
    confirmpasscontroler.clear();
  }

  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Form(
              key: keyForm, //2
              child: Column(
                children: [
                  Image.asset("assets/freed.png"),
                  SizedBox(height: 15),

                  // form 1
                  TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Name",
                      labelText: "Enter Name",
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter name";
                      }
                      if (!RegExp('[a-zA-Z]').hasMatch(value)) {
                        return "please name have character only";
                      }
                      return null;
                    },
                  ), //text form field 1
                  SizedBox(height: 13),

                  // form 2
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Email",
                      labelText: "Enter Email",
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter email";
                      }
                      if (!RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
                      ).hasMatch(value)) {
                        return "enter correct concept email";
                      }
                      return null;
                    },
                  ), //text form field 2
                  SizedBox(height: 10),
                  // form 3
                  TextFormField(
                    controller: phoneController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Phone",
                      labelText: "Phone Number",
                      prefixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter phone number";
                      }
                      if (!RegExp(
                        r'[+]?(\d{1,3})?[\s.-]?\(?\d{1,3}\)?[\s.-]?\d{2,4}[\s.-]?\d{2,4}[\s.-]?(\d{2,4})?',
                      ).hasMatch(value)) {
                        return "enter correct phone number";
                      }
                      return null;
                    },
                  ), //text form field 3
                  SizedBox(height: 10),
                  //  واقف هنا لسه
                  // form 4
                  TextFormField(
                    controller: passwordcontoller,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Password",
                      labelText: "Enter Password",
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: Icon(Icons.remove_red_eye),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "enter password please";
                      }
                      if (value.length <= 6) {
                        return "valid password, can be 6 A_Z  and 1-9";
                      }
                      return null;
                    },
                  ), //text form field 4
                  SizedBox(height: 10),

                  // form 5
                  TextFormField(
                    controller: confirmpasscontroler,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Password",
                      labelText: "Confirm Password",
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: Icon(Icons.remove_red_eye),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter confirm password";
                      } else if (value != passwordcontoller.text) {
                        return "Password don't match";
                      }
                      return null;
                    },
                  ), //text form field 5
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(0, 60),
                        backgroundColor: const Color.fromARGB(
                          255,
                          160,
                          74,
                          68,
                        ), //
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: () {
                        if (keyForm.currentState!.validate()) {
                          emailController.clear();
                          nameController.clear();
                          passwordcontoller.clear();
                          confirmpasscontroler.clear();
                          phoneController.clear();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        }
                      },
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already Have An Account",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Log In",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

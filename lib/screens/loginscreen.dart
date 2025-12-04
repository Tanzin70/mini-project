import 'package:flutter/material.dart';
import 'package:grocylist/screens/main_page.dart';
import 'package:grocylist/functions/functions.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController usrcntrl = TextEditingController();
  final TextEditingController passcntrl = TextEditingController();
  @override
  void dispose() {
    usrcntrl.dispose();
    passcntrl.dispose();
    super.dispose();
  }

  void login() async {
    if (_formkey.currentState!.validate()) {
      await saveUser(usrcntrl.text.trim(),passcntrl.text.trim());
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainPage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("please fill all fields")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/logobg.jpg', fit: BoxFit.cover),
          Center(
            child: Container(
              margin: const EdgeInsets.all(24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Color.fromRGBO(255, 179, 0, 1),
                  width: 2,
                ),
              ),
              child: Form(
                key: _formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Welcome Back!",
                      style: TextStyle(
                        fontSize: 32,
                        color: Color.fromRGBO(255, 179, 0, 1),
                        fontWeight: FontWeight.bold,
                        fontFamily: "Inknut Antiqua",
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Sign in to access your lists.",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(179, 17, 15, 15),
                      ),
                    ),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: usrcntrl,
                      decoration: InputDecoration(
                        labelText: 'Username:',
                        labelStyle: TextStyle(color: Colors.white),
                        hintText: 'Enter your Username/Email',
                        hintStyle: TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: const Color.fromRGBO(44, 44, 44, 1),
                        border: OutlineInputBorder(),
                      ),
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Username is Required";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: passcntrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password:',
                        labelStyle: TextStyle(color: Colors.white),
                        hintText: 'Enter your Password',
                        hintStyle: TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: const Color.fromRGBO(44, 44, 44, 1),
                        border: OutlineInputBorder(),
                      ),
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Password is required";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      style: ButtonStyle(
                        foregroundColor: WidgetStateProperty.all(Colors.white),
                        minimumSize: WidgetStateProperty.all(
                          Size(double.infinity, 55),
                        ),
                        shape: WidgetStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        backgroundColor: WidgetStateProperty.all(
                          const Color.fromRGBO(255, 179, 0, 1),
                        ),
                      ),
                      onPressed: login,                      
                      child: const Text("LOGIN"),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "By clicking continue, you agree to our Terms of Services and Privacy Policy",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

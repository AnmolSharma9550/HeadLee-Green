import 'package:flutter/material.dart';
import 'package:headlee_green/Home.dart';
import 'package:headlee_green/loginModel/loginModel.dart';
import 'package:headlee_green/signUP.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apiServices/apiServices.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var errorMessage = '';
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();
  final ApiServices apiService = ApiServices();

  void validation() {
    String phoneNumber = phoneController.text.toString();
    String password = passwordController.text.toString();
    _login(phoneNumber, password);
  }

  // Future<void> _login(String phoneNumber, String password) async {
  //   LoginModel? login = await apiService.login(phoneNumber, password);
  //
  //   if (login != null) {
  //     Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
  //   } else {
  //     setState(() {
  //       errorMessage = 'Invalid login credentials';
  //     });
  //   }
  // }

  void _login(String phoneNumber, String password) async {
    LoginModel? user = await apiService.login(phoneNumber, password);

    String? id = user?.id.toString();
    String? name = user?.name.toString();
    String? address = user?.address.toString();

    if (user?.status == 200) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Logged In')));

      final SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setString('user_id', id!);
      await prefs.setString('name', name!);
      await prefs.setString('address', address!);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Home()),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Enter Valid Details')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Image.asset(
                  'assets/images/login.png',
                  height: 200,
                ),
                const SizedBox(height: 100),
                const Text(
                  'Login to your account',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // const SizedBox(height:10),
                const Text(
                  'Welcome back, please enter your details',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 40),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.phone,
                      color: Colors.grey,
                    ),
                    hintText: 'Enter phone number',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                TextField(
                  controller: passwordController,
                  // obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Colors.grey,
                    ),
                    suffixIcon: const Icon(Icons.visibility),
                    hintText: 'Enter Password',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      // Handle forgot password action
                    },
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Colors.orange,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      validation();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'LOGIN',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 130),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => signUP()));
                  },
                  child: const Text.rich(
                    TextSpan(
                      text: "Don't have an account? ",
                      children: [
                        TextSpan(
                          text: 'Sign up',
                          style: TextStyle(
                              color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

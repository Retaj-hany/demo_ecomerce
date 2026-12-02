import 'package:demo_ecomerce/providers/auth_provider.dart';
import 'package:demo_ecomerce/screens/home_screen.dart';
import 'package:demo_ecomerce/screens/signup_screen.dart';
import 'package:demo_ecomerce/widgets/custom_textfeilds.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<AuthProvider>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                Icon(Icons.person_add_alt, size: 70),
                SizedBox(height: 50),
                Text(
                  "Login",
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 40,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 10),

                CustomTextfeilds(
                  controller: email,
                  prefixIcon: Icons.email,
                  text: "Email",
                ),

                SizedBox(height: 10),

                CustomTextfeilds(
                  controller: password,
                  prefixIcon: Icons.lock_outline_rounded,
                  text: "Password",
                ),
                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool success = await objectProvider.Login(
                        email: email.text,
                        password: password.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(
                            child: Text(
                              "${objectProvider.model?.message ?? ""}",
                            ),
                          ),
                          backgroundColor: success ? Colors.green : Colors.red,
                        ),
                      );
                      if (success) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),
                Row(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
                  children: [
                    Text(
                      "Don't have account?",
                      style: TextStyle(fontWeight: .w400),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "SignUp",
                        style: TextStyle(
                          fontWeight: .bold,
                          color: Colors.purple,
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
    );
  }
}

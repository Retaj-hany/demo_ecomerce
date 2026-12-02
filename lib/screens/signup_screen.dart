import 'package:demo_ecomerce/providers/auth_provider.dart';
import 'package:demo_ecomerce/screens/login_screen.dart';
import 'package:demo_ecomerce/widgets/custom_textfeilds.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();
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
                  "SignUp",
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 40,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 17),

                CustomTextfeilds(
                  controller: name,
                  prefixIcon: Icons.person_2_outlined,
                  text: "Username",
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
                SizedBox(height: 10),

                SizedBox(height: 10),

                CustomTextfeilds(
                  controller: phone,
                  prefixIcon: Icons.phone_enabled_outlined,
                  text: "Phone",
                ),
                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool success = await objectProvider.SignUp(
                        name: name.text,
                        email: email.text,
                        password: password.text,
                        phone: phone.text,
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
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      }
                    }
                  },
                  child: Text("SignUp"),
                ),
                Row(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
                  children: [
                    Text(
                      "Already have account?",
                      style: TextStyle(fontWeight: .w400),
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
                        "Login",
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

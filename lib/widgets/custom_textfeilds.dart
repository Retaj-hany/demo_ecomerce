import 'package:flutter/material.dart';

class CustomTextfeilds extends StatelessWidget {
  CustomTextfeilds({
    super.key,
    required this.controller,
    required this.prefixIcon,
    required this.text,
  });

  final String text;
  final IconData prefixIcon;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please fill data";
        } else if (text == "Email" && !value.contains("@gmail.com")) {
          return "Enter valid Email";
        } else if (text == "Pasword" && value.length < 8) {
          return "Paswword at least 8 characters";
        }
      },
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon),
        labelText: text,
        border: OutlineInputBorder(borderRadius: .circular(30)),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AppField extends StatelessWidget {
  const AppField({
    super.key, required this.hintText, required this.endIcon, required this.obscureText,
  });

  final String hintText;
  final Widget endIcon;
  final bool obscureText;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      decoration: InputDecoration(
          filled: true,
          suffixIcon: endIcon,
          fillColor: Color(0xfff3f3f3),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Color(0xffFF5E00)
              )
          ),

          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.transparent,
              )
          ),
          hintText: hintText,
          hintStyle: TextStyle(
              color: Color(0xffAC8E71)
          )
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:store_vegetabels/features/widgets/app_field.dart';

class CustomPasswordField extends StatefulWidget {

  final String hintText;

  const CustomPasswordField({super.key, required this.hintText});


  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool isHidden = true;
  @override
  Widget build(BuildContext context) {
    return AppField(
        hintText: widget.hintText,
        endIcon: GestureDetector(
          onTap: (){
            setState(() {
              isHidden=! isHidden;
            });
          },

          child: isHidden?
          Icon(
              Icons.visibility_off_rounded
          ):

          Icon(
              Icons.remove_red_eye
          ),


        ),
        obscureText: isHidden);
  }
}

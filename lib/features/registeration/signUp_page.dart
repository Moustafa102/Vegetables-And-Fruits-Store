import 'package:flutter/material.dart';
import 'package:store_vegetabels/NavBar/home_nav.dart';
import 'package:store_vegetabels/features/widgets/app_field.dart';

import '../widgets/custom_password_field.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios_new,
          color: Color(0xffFF5E00),
        ),
        title: Text("Sign Up",
          style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color:Color(0xffFF5E00)
          ),

        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset("assets/images/signUp.png",
            ),
            Text(
              "Please enter your information to \n create an account",
              style: TextStyle(
                  fontSize: 20, color: Color(0xff6D3805)
              ),
            ),

            SizedBox(
              height: 10,
            ),


            AppField(hintText: "Name", endIcon: SizedBox(), obscureText: false),
            SizedBox(
              height: 10,
            ),

            AppField(hintText: 'Email', endIcon: SizedBox(), obscureText: false,),
            SizedBox(
              height: 10,
            ),

            CustomPasswordField(hintText: "Password"),

            SizedBox(
              height: 10,
            ),

            CustomPasswordField(hintText: "Confirm Password"),

            SizedBox(
              height: 10,
            ),

            SizedBox(
              height: 8,
            ),

            ElevatedButton(
              onPressed: (){
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => HomeNav(),));

              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFF5E00),
                  minimumSize: const Size.fromHeight(60),

              ),
              child: Text('Sign up',
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white
                ),
              ),
            ),

            SizedBox(
              height: 21,
            ),


          ],
        ),


      ),
    );
  }
}


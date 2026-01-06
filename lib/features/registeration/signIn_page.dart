import 'package:flutter/material.dart';
import 'package:store_vegetabels/NavBar/home_nav.dart';
import 'package:store_vegetabels/features/registeration/signUp_page.dart';

import '../widgets/app_field.dart';
import '../widgets/custom_password_field.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,

        
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_new,
            color: Color(0xffFF5E00),
          ),
        ),
        title: Text("Sign In",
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
        padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset("assets/images/signIn.png",
              ),
              Text(
                  "Please Enter Your Email and \n password to access your account",
                style: TextStyle(
                  fontSize: 20, color: Color(0xff6D3805)
                ),
              ),

              SizedBox(
                height: 12,
              ),


              AppField(hintText: 'Email', endIcon: SizedBox(), obscureText: false,),

              SizedBox(
                height: 12,
              ),

              CustomPasswordField(hintText: "Password",),

              SizedBox(
                height: 12,
              ),

              Text(
                "Forget Password",
                textAlign: TextAlign.end,

                style: TextStyle(
                  color: Color(0xffFF5E00),fontSize: 16,


                ),
              ),

              SizedBox(
                height: 12,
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
                  child: Text('Sign In',
                  style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white
                  ),
                  ),
              ),

              SizedBox(
                height: 21,
              ),

              Row(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  Text(
                    "Don’t have an account?",
                    style: TextStyle(
                      color: Color(0xff6D3805),fontSize: 18,
                    ),

                  ),

                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) =>SignUp(),)),
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Color(0xffFF5E00),fontSize: 18,

                      ),

                    ),
                      
                      
                  ),

                ],
              )

            ],
          ),


      ),
    );
  }
}


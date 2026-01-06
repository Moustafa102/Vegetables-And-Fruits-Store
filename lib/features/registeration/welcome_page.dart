import 'package:flutter/material.dart';
import 'package:store_vegetabels/features/registeration/signIn_page.dart';
import 'package:store_vegetabels/features/registeration/signUp_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset("assets/images/welcome.png",
              height: 362,
              //width: 200,
            ),

            SizedBox(
              height: 100,
            ),

            Column(

              children: [
                Text(
                  "Welcome to our app",
                  style: TextStyle(
                    color: Color(0xff7F4E1D),
                    fontSize: 24,
                  ),
                ),

                SizedBox(
                  height: 12,
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center ,
                    children
                        :[
                      Text(
                        " Shop online and get groceries delivered from stores to your home in as fast as 1 hour ",
                        style: TextStyle(
                          color: Color(0xff7F4E1D),
                          fontSize: 20,

                        ),
                        textAlign: TextAlign.center,


                      ),
                    ]
                  ),
                ),

                SizedBox(
                  height: 16,
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [

                    ElevatedButton(
                      onPressed: (){
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => SignIn(),)
                        );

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
                      height: 18,
                    ),

                    ElevatedButton(
                      onPressed: (){

                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => SignUp(),)
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: Colors.deepOrange, width: 2),
                        elevation: 0,
                        minimumSize: const Size.fromHeight(60),
                        backgroundColor: Colors.white,
                      ),
                      child: Text('Sign up',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xffFF5E00)
                        ),
                      ),
                    ),

                  ],
                )

              ],

            ),

          ],


        ),
      ),

    );
  }
}

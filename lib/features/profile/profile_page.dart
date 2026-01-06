import 'package:flutter/material.dart';
import 'package:store_vegetabels/features/registeration/signIn_page.dart';

import '../widgets/app_switcher.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(

        backgroundColor: Colors.white,

        leading: SizedBox.shrink(),

        title: Text("Profile",
          style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color:Color(0xffFF5E00)
          ),

        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,

      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(

          spacing: 33,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Row(
                  children: [

                   Image.asset("assets/images/user.png",
                   width: 28,
                   height: 26,
                   ),

                    SizedBox(
                      width: 10,
                    ),


                    Text("Edit Profile",
                      style: TextStyle(
                          color: Color(0xff804F1E),
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),

                    ),


                  ],
                ),
                
                Icon(Icons.arrow_forward_ios,
                color: Color(0xff804F1E),

                )

              ],



            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Row(

                  children: [

                    Image.asset("assets/images/key.png",

                      width: 28,
                      height: 24,

                    ),

                    SizedBox(
                      width: 10,
                    ),

                    Text("Change Password",
                      style: TextStyle(
                        color: Color(0xff804F1E),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),

                    ),

                  ],
                ),

                Icon(Icons.arrow_forward_ios,
                  color: Color(0xff804F1E),

                )

              ],

            ),

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Row(

                  children: [

                    Image.asset("assets/images/cart.png",
                    width: 28,
                    height: 26,

                    ),

                    SizedBox(
                      width: 10,
                    ),

                    Text("My Cards",
                      style: TextStyle(
                          color: Color(0xff804F1E),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,

                      ),

                    ),



                  ],

                ),

                Icon(Icons.arrow_forward_ios,
                  color: Color(0xff804F1E),

                )

              ],

            ),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(

                spacing: 33,
                children: [

                  Row(
                    children: [
                      Text("App Settings",
                        style: TextStyle(
                          color: Color(0xffFF5E00),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,

                        ),

                      ),

                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Row(

                        children: [

                          Image.asset("assets/images/bell.png"
                          ),

                          SizedBox(
                            width: 10,
                          ),


                          Text("Notifications",

                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff804F1E)
                            ),

                          ),
                        ],



                      ),

                      Scroller(),

                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Row(

                        children: [

                          Image.asset("assets/images/languge.png"),

                          SizedBox(
                            width: 10,
                          ),

                          Text("Language",
                            style: TextStyle(
                                color: Color(0xff804F1E),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),

                          ),

                        ],
                      ),
                      Row(
                        children: [

                          Text("English",
                            style: TextStyle(
                              color: Color(0xff804F1E),
                              fontSize: 22,
                            ),
                          
                          
                          ),

                          Icon(Icons.arrow_forward_ios,
                            color: Color(0xff804F1E),

                          )

                        ],

                      )

                    ],

                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Row(
                        children: [

                          Image.asset("assets/images/logout.png"),

                          SizedBox(
                            width: 10,
                          ),




                          GestureDetector(
                            onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => SignIn(),)),
                            child: Text("LogOut",

                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff804F1E)
                              ),

                            ),
                          ),


                        ],

                      ),



                    ],



                  ),

                ],

              ),
            )

          ],

        ),
      ),


    );
  }
}


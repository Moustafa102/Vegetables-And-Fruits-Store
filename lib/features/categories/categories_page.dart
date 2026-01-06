// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
//
//
// class Categories extends StatelessWidget {
//   const Categories({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       appBar: AppBar(
//
//         backgroundColor: Colors.white,
//
//
//         title: Text("Categories",
//
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: Color(0xffFF5E00)
//           ),
//
//
//         ),
//         centerTitle: true,
//       ),
//
//       backgroundColor: Colors.white,
//
//       body: Padding(
//
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           spacing: 20,
//           children: [
//
//             TextFormField(
//
//               decoration: InputDecoration(
//                 filled: true,
//                 fillColor: Color(0xfff3f3f3),
//                 focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(
//                         color: Color(0xffFF5E00)
//                     )
//                 ),
//
//                 enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(
//                       color: Colors.transparent,
//
//                     )
//                 ),
//
//                 prefixIcon:Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//
//                     children: [
//
//                       Image.asset("assets/images/search.png",
//
//                         height: 26,
//                         width: 30,
//
//
//                       ),
//
//                       SizedBox(
//                         width: 10,
//                       ),
//
//                       Text("Search",
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Color(0xff6D380591)
//                         ),
//
//                       )
//
//                     ],
//
//                   ),
//                 ),
//
//
//
//
//
//
//
//
//
//
//
//               ),
//             ),
//
//
//
//             Row(
//
//               mainAxisAlignment: MainAxisAlignment.center,
//
//               children: [
//
//                 Image.asset("assets/images/fruit.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//                 SizedBox(
//                   width: 26,
//                 ),
//
//                 Image.asset("assets/images/vegetabls.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//                 SizedBox(
//                   width: 26,
//                 ),
//
//                 Image.asset("assets/images/meat.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//               ],
//
//             ),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//
//
//               children: [
//
//                 Image.asset("assets/images/fish.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//                 SizedBox(
//                   width: 26,
//                 ),
//
//                 Image.asset("assets/images/seafood.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//                 SizedBox(
//                   width: 26,
//                 ),
//
//                 Image.asset("assets/images/juice.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//               ],
//
//             ),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//
//
//               children: [
//
//                 Image.asset("assets/images/egg.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//                 SizedBox(
//                   width: 26,
//                 ),
//
//                 Image.asset("assets/images/icecream.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//                 SizedBox(
//                   width: 26,
//                 ),
//
//                 Image.asset("assets/images/cack.png",
//                   width: 100,
//                   height: 135,
//
//                 ),
//
//               ],
//
//             ),
//
//           ],
//
//         ),
//       ),
//
//     );
//   }
// }



import 'package:flutter/material.dart';

class Category extends StatelessWidget {

  const Category({super.key,  this.showBackArow = true});

  final bool showBackArow;



  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xffff5e00);
    const secondaryColor = Color(0xff6D3805);
    const lightSecondaryColor = Color(0x916D3805);
    const backgroundColor = Color(0xfff3f3f3);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading:  showBackArow ?BackButton(color: Color(0xfffff7300)):
        SizedBox.shrink(),
        backgroundColor: Colors.white,
        title: Text(
          "Category",
          style: TextStyle(
            color: mainColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Search Bar
            Padding(
              padding: EdgeInsets.fromLTRB(10, 0, 23, 37),
              child: Container(
                color: backgroundColor,
                height: 48,
                child: Row(
                  children: [
                    SizedBox(width: 13),
                    Icon(Icons.search, color: lightSecondaryColor),
                    Text(
                      "  Search",
                      style: TextStyle(
                        color: lightSecondaryColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Categories
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(

                spacing: 24,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    spacing: 22,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffEDD0FF),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/greb.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fruits",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFD9BA),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/vegetables.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Vegetables",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFACCCC),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/meat.png",
                              width: 69,
                            ),
                          ),
                          Text("Meat", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    spacing: 22,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFBC1BD),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/fish.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fish",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFE299),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/seafood.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Sea Food",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffD3E5C4),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/juise.png",
                              width: 43,
                            ),
                          ),
                          Text("Juice", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    spacing: 22,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffEDD0FF),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/greb.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fruits",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFD9BA),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/vegetables.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Vegetables",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFACCCC),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/meat.png",
                              width: 69,
                            ),
                          ),
                          Text("Meat", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    spacing: 22,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFBC1BD),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/fish.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fish",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFE299),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/seafood.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Sea Food",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffD3E5C4),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/juise.png",
                              width: 43,
                            ),
                          ),
                          Text("Juice", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


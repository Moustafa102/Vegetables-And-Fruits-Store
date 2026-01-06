import 'package:flutter/material.dart';
import '../../core/resources/app_colors.dart';
import '../cart/view.dart';
import '../categories/categories_page.dart';
import '../profile/profile_page.dart';
import '../widgets/cart_item.dart';
import '../widgets/deals_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});



  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<String> images=["assets/images/Appel.png","assets/images/banana.png","assets/images/Appel.png"];
  List<String> names=["Red Apple","original Banana","Red Apple"];
  List<String> prices=[r"$ 4,99",r"$ 5,35",r"$ 4,99"];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 42, 10, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          
          children: [
            
            Image.asset("assets/images/main_Image.png"),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text("Categories",

                    style: TextStyle(
                      fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff6D3805)
                    ),


                  ),




                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Category() ,)),

                    child: Text("see all",
                      style: TextStyle(
                        fontSize: 20,
                          color: Color(0xffFF5E00)
                      ),
                    ),
                  ),

                ],

              ),


            ),
            SizedBox(
              height: 10,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 8,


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
                            style: TextStyle(color: AppColors.secondaryColor),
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
                            style: TextStyle(color:AppColors.secondaryColor),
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
                          Text("Meat", style: TextStyle(color: AppColors.secondaryColor)),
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
                            style: TextStyle(color: AppColors.secondaryColor),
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
                            style: TextStyle(color:AppColors.secondaryColor),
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
                          Text("Meat", style: TextStyle(color: AppColors.secondaryColor)),
                        ],
                      ),
                    ],
                  ),


                ],
              ),
            ),

            SizedBox(
              height: 10,
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Text("Popular Deals",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff6D3805)

                    ),

                  ),

                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => View_Screen(),)),
                    child: Text("see all",
                      style: TextStyle(
                          fontSize: 20,
                          color: Color(0xffFF5E00)
                      ),
                    ),
                  ),

                ],
              ),
            ),

          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
                itemCount: names.length,
                itemBuilder: (context, index) {
                  return DealsItem(dealsImage: images[index]
                    , dealsname: names[index],
                    dealsPrice: prices[index],);
                },),
          )
          ],

        ),
      ),





    );
  }
}

import 'package:flutter/material.dart';

class DealsItem extends StatelessWidget {
   const DealsItem({super.key, required this.dealsImage, required this.dealsname, required this.dealsPrice});

  final String dealsImage;
  final String dealsname;
  final String dealsPrice;

  @override
  Widget build(BuildContext context) {
    return  Container(

      width: 150,
      height: 190,
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 10,
                spreadRadius: 1
            )
          ],

          borderRadius: BorderRadius.circular(20),
          color: Colors.white
      ),

      margin:EdgeInsets.all(15),
      padding: EdgeInsets.all(12),


      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [


          Center(
            child: Expanded(
              child: Image.asset(dealsImage,
                height: 75,
              
              
              ),
            ),
          ),

          Text(dealsname,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xff6D3805)

            ),


          ),

          Text("1kg,priceg",

            style: TextStyle(

                fontSize: 12,
                color: Color(0xff929292)

            ),

          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              Text(dealsPrice,

                style: TextStyle(

                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffFF5E00)

                ),

              ),

              CircleAvatar(
                backgroundColor: Color(0xff3AA14C),
                child: Icon(Icons.add,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,

                ),


              ),

            ],


          ),

        ],

      ),

    );
  }
}

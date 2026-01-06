import 'package:flutter/material.dart';

class OrderItem extends StatelessWidget {

  final String orderNember;
  final String orderPrice;
  final String orderStatus;
  final String orderDate;
  final bool isGreen;


  OrderItem({super.key,

    required this.orderNember,
    required this.orderPrice,
    required this.orderStatus,
    required this.orderDate,
    required this.isGreen


  });


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(

          leading: CircleAvatar(
            backgroundColor: Color(0xffF37A20),
            child: Image.asset("assets/images/shopping_basket.png"),
          ),

          title: Text(orderNember,
            style: TextStyle(
              color: Color(0xff804F1E),
              fontWeight: FontWeight.bold,
              fontSize: 24,

            ),

          ),
          trailing: Text(orderPrice,
            style: TextStyle(
              color: Color(0xffF37A20),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(orderStatus,
                style: TextStyle(
                  fontSize: 18,
                  color: isGreen? Color(0xff5EC401):Colors.red,
                ),


              ),
              Text(orderDate,
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xff804F1E),
                ),

              ),
            ],

          ),
        ),
      ],
    );
  }}
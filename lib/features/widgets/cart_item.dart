import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CartItem extends StatefulWidget {
  final String cartItemImage;
  final String cartItemName;
  String cartItemPrice;

  CartItem({
    super.key,

    required this.cartItemImage,
    required this.cartItemName,
    required this.cartItemPrice,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int counter = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ListTile(
                leading: Image.asset(
                  widget.cartItemImage,
                  width: 61,
                  height: 61,
                ),
                title: Text(
                  widget.cartItemName,

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff6D3805),
                  ),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Row(
                          spacing: 5,
                          children: [
                            GestureDetector(
                              onTap: () => {

                                if (counter > 1)
                                  {
                                    setState(() {
                                      counter--;
                                      widget.cartItemPrice =
                                          (num.parse(widget.cartItemPrice) /
                                              (counter + 1) * counter).toString();
                                    }),
                                  },
                              },
                              child: CircleAvatar(
                                radius: 12,

                                backgroundColor: Colors.white,
                                child: Text(
                                  "-",
                                  style: TextStyle(color: Color(0xff6D3805)),
                                ),
                              ),
                            ),

                            SizedBox(width: 8),

                            Text(
                              "$counter",
                              style: TextStyle(color: Color(0xff6D3805)),
                            ),

                            SizedBox(width: 8),

                            GestureDetector(
                              onTap: () => {
                                setState(() {
                                  counter++;
                                  widget.cartItemPrice =
                                      (num.parse(widget.cartItemPrice) /
                                          (counter - 1) * counter).toString();
                                }),
                              },
                              child: CircleAvatar(
                                radius: 12,

                                backgroundColor: Colors.white,
                                child: Text(
                                  "+",
                                  style: TextStyle(color: Color(0xff6D3805)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Text(
                      "\$${widget.cartItemPrice}",
                      style:
                      TextStyle(color: Color(0xff6D3805),
                          fontSize: 16,
                        fontWeight: FontWeight.bold



                      ),

                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(color: Colors.grey.shade300),
      ],
    );
  }
}

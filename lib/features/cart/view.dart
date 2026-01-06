import 'package:flutter/material.dart';
import '../widgets/cart_item.dart';

class View_Screen extends StatefulWidget {

  final bool showBackArow;

  const View_Screen({super.key,this.showBackArow = true});

  @override
  State<View_Screen> createState() => _View_ScreenState();
}

class _View_ScreenState extends State<View_Screen> {
  int currentIndex = 2;



  List<String> cartNames = [
    "Red Apple",
    "Original Banana",
    "Avocado Bowl",
    "Salmon",
  ];
  List<String> images = [
    "assets/images/Appel.png",
    "assets/images/banana.png",
    "assets/images/avocado.png",
    "assets/images/salmon.png",
  ];
  List<String> prices = ["12", "10", "50", "400"];


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),

            child: widget.showBackArow ? Icon(Icons.arrow_back_ios_new, color: Color(0xfffff7300)) :
                SizedBox.shrink()

        ),
        title: Text(
          "Cart",
          style: TextStyle(
            color: Color(0xfffff5E00),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: images.length ,
                itemBuilder: (context, index) => Dismissible(
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart,
                  key: Key('${cartNames[index]}_$index'),
                  onDismissed: (_) {
                    setState(() {
                      cartNames.removeAt(index);
                      images.removeAt(index);
                      prices.removeAt(index);


                    });
                  },
                  child: CartItem(
                    cartItemImage: images[index],
                    cartItemName: cartNames[index],
                    cartItemPrice: prices[index],

                  ),


                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(0),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(46, 48),
                  backgroundColor: Color(0xffffF5E00),
                ),
                child: Text("Check Out", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

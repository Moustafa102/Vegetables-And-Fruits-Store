import 'package:flutter/material.dart';
import 'package:store_vegetabels/features/widgets/order_item.dart';

class TabBarScreen extends StatelessWidget {
  const TabBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> orderList =["#345","#346","#347","#348","#349","#350","#351"];
    List<String> orderPrice =["\$700", "\$800", "\$900","\$400","\$300", "\$900", "\$950"];
    List<String> orderStstus =["Delivered", "Cancelled","Cancelled","Delivered","Delivered","Delivered","Delivered" ];
    Map<String,bool> statusMap = {

      "Delivered" :true,
      "Cancelled": false,

    };
    List<String> orderDate =["October 22, 2018","October 5, 2019","October 12, 2014","October 21, 2016","October 14, 2017","October 12, 2014","October 21, 2016" ];

    return DefaultTabController(

        length: 2,

        child: Scaffold(

          appBar: AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: Icon(Icons.arrow_back_ios_new,
              color: Color(0xffFF5E00),
            ),
            title: Text("Orders",
              style: TextStyle(
                color: Color(0xffFF5E00),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),


            ),
            centerTitle: true,

            bottom: TabBar(

              unselectedLabelStyle: TextStyle(
                fontSize: 18,
                color: Color(0xff6D3805)
              ),

              labelStyle: TextStyle(
                fontSize: 18,
                color: Color(0xffFF5E00)
              ),

              dividerColor: Colors.grey.shade300,
              indicatorWeight: 4,
              indicatorColor: Color(0xfff37a20),
              tabs: [
                 Tab(
                   text: "Ongoing",),

                Tab(
                  text: "History",
                )

            ],

            ),

          ),

          body: ListView.builder(

            itemCount: orderList.length,

            itemBuilder: (context, index)=> OrderItem(orderNember: orderList[index], orderPrice: orderPrice[index], orderStatus: orderStstus[index], orderDate:orderDate[index] , isGreen: statusMap[orderStstus[index]]??true,),
          )

          ),
    );
  }
}

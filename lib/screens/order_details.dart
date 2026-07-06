import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Details",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),),

      body: ListView.builder(
          itemCount: orderList.length,
          itemBuilder: (context,index)
      {
        Product products = orderList[index];
        return ListTile(
          leading: Image.asset(products.image,width: 50),
          title: Text(products.name),
          subtitle: Text(products.brand),
          trailing: Text("${products.price}"),
        );
      }
      ),
    );
  }
}

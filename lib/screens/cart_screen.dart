import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/screens/order_details.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double getTotalAmount(){
    double total =0;
    for(var product in cartitems){
      total+= product.price * product.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white,boxShadow: [BoxShadow(blurRadius: 10,color: Colors.black12)]),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text("Total",style: TextStyle(fontSize: 18),),
                Spacer(),
                Text("\$${getTotalAmount().toStringAsFixed(2)}",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffe05353),padding: EdgeInsets.symmetric(vertical: 15),
              ),onPressed: (){
                orderList.addAll(cartitems);
                cartitems.clear();
                Navigator.push(context, MaterialPageRoute(builder: (context) => OrderDetails()),);
              }, child: Text("Pay Now",style: TextStyle(color: Colors.white),)),
            )
          ],
        ),
      ),
      body:cartitems.isEmpty?Center(
        child: Text("Cart is Empty",style: TextStyle(fontSize: 20),),
      )
      :ListView.builder(
          itemCount: cartitems.length,
          itemBuilder: (context,index)
          {
            final product = cartitems[index];
            return ListTile(
              leading: Image.asset(product.image),
              title: Text(product.name),
              subtitle: Text(product.price.toString()),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed: (){
                    setState(() {
                      if(product.quantity <=0){
                        cartitems.removeAt(index);
                      }
                    });
                  }, icon: Icon(Icons.remove),),
                  Text(product.quantity.toString()),
                  IconButton(onPressed: (){
                    setState(() {
                      product.quantity++;
                    });
                  }, icon: Icon(Icons.add),),
                ],
              ),
            );
          }
      ),

    );
  }
}

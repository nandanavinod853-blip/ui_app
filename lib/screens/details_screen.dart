import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/screens/cart_screen.dart';

class DetailsScreen extends StatelessWidget {

  final Product product;

  const DetailsScreen({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product details",style: TextStyle(fontWeight: FontWeight.bold),),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image(image: AssetImage(product.image),
          height: 300,
          fit: BoxFit.cover,),
          SizedBox(height: 30,),
          Padding(padding: EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 27),),

                  Row(
                    children: [
                      Icon(Icons.star,color: Colors.amber,),
                      Text(product.rating.toString(),style: TextStyle(fontSize: 20),),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    spacing: 40,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(product.price.toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25,color: Colors.black),),
                      GestureDetector
                      (
                      onTap: (){
                        int existingIndex = cartitems.indexWhere((item)=>item.name== product.name);

                        if (existingIndex!=-1){
                          cartitems[existingIndex].quantity++;
                        }
                        else {
                          cartitems.add(product);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Item added to cart"),),
                        );
                        Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                             },
                        child: Container(
                        height: 45,
                        width: 150,
                        decoration: BoxDecoration(
                          color: Colors.white,borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text("Add to Cart",style: TextStyle(color: Colors.black,fontWeight:FontWeight.bold,fontSize: 20),),
                        ),
                      ),
                      )

                    ],
                  ),
                ],
              ),

Spacer(),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

              ),
              child: Column(
                spacing: 10,
                children: [
                  CircleAvatar(
                    child: Icon(Icons.add),
                  ),
                  Text("09"),
                  CircleAvatar(
                    child: Icon(Icons.remove),
                  ),

                ],
              ),
            ),

            ],
          ),

          ),
          SizedBox(height: 25,),
          Text("About",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
          Text(product.description,style: TextStyle(fontSize: 15),),

          Spacer(),
          Container(
            height: 75,width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              children: [
                SizedBox(width: 25,),
                Text("Buy Now",style: TextStyle(color: Colors.white,fontSize: 22,fontWeight: FontWeight.bold),),
                Spacer(),
                Text(product.price.toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,color: Color(0xff7B61FF)),),
                Container(
                  height: 60,width: 60,
                  decoration: BoxDecoration(color: Color(0xff7B61FF),shape: BoxShape.circle),
                  child: Icon(Icons.arrow_forward_ios,color: Colors.white,),
                ),

              ],
            ),
          )
        ],
      ),
    );
  }
}

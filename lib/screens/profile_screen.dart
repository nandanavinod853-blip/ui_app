import 'package:flutter/material.dart';
import 'package:ui_app/screens/address_screen.dart';
import 'package:ui_app/screens/order_details.dart';
import 'package:ui_app/widgets/custom_profile.dart';

class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(child: Padding(padding: EdgeInsets.all(20),child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.notifications_on_outlined),SizedBox(width: 20),
                Icon(Icons.shopping_cart_outlined),
              ],
            ),
            SizedBox(height: 30,),
            Text("Profile",style: TextStyle(fontSize: 36,fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/images/images.jpg'),
                ),
                SizedBox(width: 15,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Niharika",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                    Text("+91 6234569812",style: TextStyle(fontSize: 15),)
                  ],
                )
              ],
            ),
            SizedBox(height: 10,
            ),
            Text("Order History",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold,),),
            SizedBox(height: 8,),
            Card(
              child: CustomProfile(icon: Icons.shopping_bag_outlined, title: "My Orders", onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => OrderDetails()));
              },)
            ),
            SizedBox(height: 32,),
            Text("My Account",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            Card(
              child: Column(
                children: [
                  CustomProfile(icon: Icons.person_outline, title: "Edit Profile", onTap: (){},),
                  Divider(),
                  CustomProfile(icon: Icons.location_on_outlined, title: "My Address", onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AddressScreen(),));
                  })
                ],
              ),
            ),
            SizedBox(height: 32,),
            Text("Help",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            Card(
              child:CustomProfile(icon: Icons.description_outlined, title: "About", onTap: (){}),
            )
          ],
        ),
      ),)),
      );
  }
}

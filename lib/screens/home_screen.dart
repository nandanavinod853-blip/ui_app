import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/screens/details_screen.dart';
import 'package:ui_app/services/favorite_service.dart';
import 'package:ui_app/widgets/custom_category_title.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List categories = ["All","T-Shirts","Jackets","Joggers","Tops","Kurtas","Skirts","Shoes"];

  List colors = [0xfff79292, 0xff000000,0xff000000,0xff000000,0xff000000,0xff000000,0xff000000,0xff000000];

  List image = ['assets/images/images (1).jpg','assets/images/earbuds.jpg','assets/images/headphones.jpg','assets/images/gaming.jpg',
    'assets/images/studio.jpg','assets/images/bluetoothlight.jpg',];

  List name = ["Urban Travel Backpack","Wireless Earbuds Pro","Noise Cancelling Headphones","Gaming Headset X","Studio Monitor Headphones",
    "Bluetooth Headphones Lite"];

  List description = ["A spacious backpack suitable for college, office, and travel.",
  "Compact wireless earbuds with crystal clear sound and long battery life.",
  "Premium headphones with active noise cancellation technology."
  "Comfortable gaming headset with immersive surround sound.",];

  List price = [1499.0,2499.0,3999.0,4499.0,];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            CircleAvatar(
              radius: 27,
              backgroundImage: AssetImage('assets/images/images.jpg'),
            ),
            Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Niharika"),
                Text("niha1@gmail.com")
              ],
            )
          ],
        ),
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.notifications_active_outlined,size: 25,),
          ),
          SizedBox(width: 20,)
        ],
      ),
      body:
      SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),
        child: Column(
          spacing: 10,
           children: [
             Row(
               spacing: 20,
               children: [
                 Expanded(child: TextField(decoration: InputDecoration(
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(4)
                   ),
                   prefixIcon: Icon(Icons.search),
                   hintText: "Search"
                 ),),),
                 Container(
                   height: 50,
                   width: 50,
                     decoration: BoxDecoration(
                       color: Color(0xffe05353),
                       borderRadius: BorderRadius.circular(4)
                     ),
                   child: Icon(Icons.filter_list_rounded,color: Colors.white,),
                 )
               ],
             ),
             Container(
               width: double.infinity,
               padding: EdgeInsets.symmetric(vertical: 15,horizontal: 20),
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(15),
                 color: Color(0xfff79292),
               ),
               child: Row(
                 spacing: 20,
                 children: [
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     spacing: 5,
                     children: [
                       Text("Special Offer Super",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                       Text("sales",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                       Text("Save up to 50% off",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                       Container(
                         padding: EdgeInsets.all(10),
                         decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(20),
                           color: Color(0xffe05353),
                         ),
                         child: Text("Get Offer",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,color: Colors.white),),
                       ),
                     ],
                   ),
                   ClipRRect(
                     borderRadius: BorderRadius.circular(40),
                     child: Image(image: AssetImage('assets/images/sneaker.jpg'),height: 100,width: 130,),
                   ),
                 ],
               ),
             ),
             SizedBox(
               height: 35,
               child: ListView.builder(
                   itemCount: categories.length,
                   scrollDirection: Axis.horizontal,
                   itemBuilder: (context, index){
                     return CustomCategoryTitle(color: colors[index], titleText: categories[index]);
                   })
             ),
             Row(
               children: [
                 Text("Popular Products",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,),),
                 Spacer(),
                 TextButton(onPressed: (){}, child: Text("see all",style: TextStyle(color: Color(0xffe05353)),))
               ],
             ),
                 GridView.builder(
                     itemCount: 5,
                     shrinkWrap: true,
                     physics: NeverScrollableScrollPhysics(),
                     gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                     crossAxisCount: 2,
                 crossAxisSpacing: 3,mainAxisSpacing: 3,
                 mainAxisExtent: 300),
                     itemBuilder: (context,index){
                   return InkWell(
                     onTap: (){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>
                       DetailsScreen(product: products[index],),),
                       );
                     },
                     child: Container(
                       padding: EdgeInsets.all(10),
                       decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.circular(15),
                       ),
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         spacing: 5,
                         children: [
                           Stack(
                             children: [
                               ClipRRect(
                                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                               child: Image(image: AssetImage(products[index].image),fit: BoxFit.cover,height: 80,),
                               ),
                                 Positioned(right: 10,top: 10,child: IconButton(onPressed: () async {
                                   setState(()  {
                                     products[index].isFavorite = !products[index].isFavorite;});
                                     if(products[index].isFavorite)
                                       {
                                        await FavoriteService.add(products[index],);
                                       }
                                     else{
                                      await FavoriteService.remove(products[index],);
                                     }
                                   }
                                 , icon: Icon(Icons.favorite,color: products[index].isFavorite ? Colors.red: Colors.greenAccent,))),
                             ],
                           ),
                           Padding(
                               padding: const EdgeInsets.all(8.0),
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             spacing: 5,
                             children: [
                               Text(products[index].name,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                               Text(products[index].description),
                               Text("\$${products[index].price}"),
                             ],
                           ),
                           )

                         ],
                       ),
                     ),
                   );
                     })
               ],
             )
             // Row(
             //   spacing: 5,
             //   children: [
             //     CustomCategoryTitle(titleText: "All",color: 0xfff79292),
             //     CustomCategoryTitle(titleText: "T-Shirts",color: 0xfff0000),
             //     CustomCategoryTitle(titleText: "Jackets",color: 0xfff0000),
             //     CustomCategoryTitle(titleText: "Joggers",color: 0xfff0000),
             //   ],
             // )

        ),
      ),

    );
  }
}

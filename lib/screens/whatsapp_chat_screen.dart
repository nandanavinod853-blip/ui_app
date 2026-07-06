// import 'package:flutter/material.dart';
//
// class WhatsappChatScreen extends StatelessWidget {
//   const WhatsappChatScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xff13181e),
//       appBar: AppBar(
//         title: Text("WhatsApp"),
//         backgroundColor: Color(0xff13181e),
//         foregroundColor: Colors.white,
//         actions: [
//           Icon(Icons.qr_code_scanner_rounded),
//           SizedBox(width: 10,),
//           Icon(Icons.camera_alt_outlined),
//           SizedBox(width: 10,),
//           Icon(Icons.more_vert),
//           SizedBox(width: 10,)
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: Column(
//           spacing: 15,
//           children: [
//             TextField(
//               decoration: InputDecoration(
//                 fillColor: Colors.grey,
//                 filled: true,
//                 hintText: "Ask Meta AI or Search",
//                 prefixIcon:Icon(Icons.search_rounded),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(20)
//                 )
//               ),
//             ),
//             Row(
//               spacing: 14,
//               children: [
//                 CircleAvatar(
//                   backgroundColor: Colors.white,
//                  radius: 31,
//                   child: Icon(Icons.person,size: 50,color: Colors.blueGrey),
//                 ),
//                 Column(
//                   spacing: 5,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Akshaya",style: TextStyle(color: Colors.white,fontSize: 22),),
//                     Text("Fud kaichoo?",style: TextStyle(color: Colors.grey,fontSize: 15),),
//                   ],
//                 ),
//                 Spacer(),
//                 Column(
//                   spacing: 5,
//                   children: [
//                     Text("11:11",style: TextStyle(color: Colors.green,fontSize: 13),),
//                     CircleAvatar(
//                       backgroundColor: Colors.green,
//                       radius: 10,
//                       child: Text("3",),
//                     )
//                   ],
//                 )
//               ],
//             ),
//             Row(
//               spacing: 14,
//               children: [
//                 CircleAvatar(
//                   backgroundColor: Colors.white,
//                   radius: 31,
//                   child: Icon(Icons.person,size: 50,color: Colors.blueGrey),
//                 ),
//                 Column(
//                   spacing: 5,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Nandhu",style: TextStyle(color: Colors.white,fontSize: 22),),
//                     Text("sughano",style: TextStyle(color: Colors.grey,fontSize: 15),),
//                   ],
//                 ),
//                 Spacer(),
//                 Column(
//                   spacing: 5,
//                   children: [
//                     Text("12:12",style: TextStyle(color: Colors.green,fontSize: 13),),
//                     CircleAvatar(
//                       backgroundColor: Colors.green,
//                       radius: 10,
//                       child: Text("3"),
//                     )
//                   ],
//                 )
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
// Text(product.description,style: TextStyle(fontSize: 25),),
// Text(product.brand,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
//
//
// ListView.builder(
// itemCount: cartitems.length,
// itemBuilder: (context,index)
// {
// final product = cartitems[index];
// return ListTile(
// leading: Image.asset(product.image),
// title: Text(product.name),
// subtitle: Text(product.price.toString()),
//
// trailing: Row(
// mainAxisSize: MainAxisSize.min,
// children: [
// IconButton(onPressed: (){
// setState(() {
// if(product.quantity >=1){
// product.quantity--;
// }
// });
// }, icon: Icon(Icons.remove),),
// Text(product.quantity.toString()),
// IconButton(onPressed: (){
// setState(() {
// product.quantity++;
// });
// }, icon: Icon(Icons.add),),
// ],
// ),
// );
// }
// ),
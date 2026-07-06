import 'package:flutter/material.dart';

class AmazonAddressPage extends StatelessWidget {
  const AmazonAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.greenAccent,
        centerTitle: true,
        leading: Center(
          child: Text("CANCEL",style: TextStyle(fontSize: 12),),
        ),
        title: Text("Your Address",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
      ),
      body: Padding(padding: EdgeInsets.all(12)
      ),
    );
  }
}

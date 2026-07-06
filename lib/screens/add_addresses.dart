import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/address.dart';

class AddAddresses extends StatefulWidget {
  const AddAddresses({super.key});

  @override
  State<AddAddresses> createState() => _AddAddressesState();
}

class _AddAddressesState extends State<AddAddresses> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final  pinCodeController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Address",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold) ,),
      ),
      body: Padding(padding: EdgeInsets.all(20),child: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: "Full Name",
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: phoneController,
            decoration: InputDecoration(
              hintText: "Phone Number",
              prefixIcon: Icon(Icons.phone),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: addressController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Address",
              prefixIcon: Padding(padding: EdgeInsets.only(bottom: 45),child: Icon(Icons.home_outlined),),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: cityController,
            decoration: InputDecoration(
              hintText: "City",
              prefixIcon: Icon(Icons.location_city),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: pinCodeController,
            decoration: InputDecoration(
              hintText: "PinCode",
              prefixIcon: Icon(Icons.location_on_outlined),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){
            final box = Hive.box<Address>('addresses');


                  Address newAddress = Address(name: nameController.text,
                  phone: phoneController.text, addres: addressController.text,
                  city: cityController.text, pin: pinCodeController.text);

              box.add(newAddress);
              Navigator.pop(context);

            },

              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,
              minimumSize: Size(double.infinity,50)),
              child:Text("Save Address",style: TextStyle(color: Colors.white),) )
        ],
      ),),
    );
  }
}

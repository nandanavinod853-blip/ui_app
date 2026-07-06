import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/address.dart';

class EditAddress extends StatefulWidget {
  final Address address;
  final int index;

  const EditAddress({super.key,required this.address,required this.index});

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {

  final formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController addresController;
  late TextEditingController cityController;
  late TextEditingController pinController;

  @override
  void initState(){
    super.initState();

    nameController = TextEditingController(text: widget.address.name);
    phoneController = TextEditingController(text: widget.address.phone);
    addresController = TextEditingController(text: widget.address.addres);
    cityController = TextEditingController(text: widget.address.city);
    pinController = TextEditingController(text: widget.address.pin);

  }

  void updateAddress(){

      final box = Hive.box<Address>('addresses');

      box.putAt(widget.index, Address(
          name: nameController.text,
          phone: phoneController.text,
          addres: addresController.text,
          city: cityController.text,
          pin: pinController.text)
      );
      Navigator.pop(context);
  }



  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Address"),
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
            maxLines: 3,
            controller: addresController,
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
            controller: pinController,
            decoration: InputDecoration(
              hintText: "PinCode",
              prefixIcon: Icon(Icons.location_on_outlined),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: updateAddress,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,
                  minimumSize: Size(double.infinity,50)),
              child:Text("Update Address",style: TextStyle(color: Colors.white),) )
        ],
      ),),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/screens/add_addresses.dart';
import 'package:ui_app/screens/edit_address.dart';

import '../sample_data/address.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Address>('addresses');
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Address",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),
      body: ValueListenableBuilder(valueListenable: box.listenable(),
          builder: (context,Box<Address> box, _){
        if(box.isEmpty){
          return const Center(
            child: Text("No Address Available"),
          );
        }
        return  ListView.builder(
            itemCount: box.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index){
              final address = box.getAt(index)!;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Text(address.name),
                      Text(address.addres),
                      Text(address.city),
                      Text(address.pin),
                      Text(address.phone),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton.icon(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => EditAddress(
                              address: address,
                              index: index,
                            )));
                          },
                          icon: Icon(Icons.edit),
                            label: Text("Edit"),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              );
            });
          }),
      floatingActionButton: InkWell(
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddAddresses()),
          );

        },
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "+Add new address",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}

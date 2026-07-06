import 'package:flutter/material.dart';
import 'package:ui_app/screens/authentication/sign_up_page.dart';

class LogInPage extends StatefulWidget {
   LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  bool isObscured = false;
  final loginKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: EdgeInsets.all(20),
      child: Form(
        key: loginKey,
        child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         spacing: 17,
         children: [
           TextFormField(
             validator: (String? value){
               if(value == null || value.isEmpty){
                 return"Enter Email to continue";
               }
             },
             decoration: InputDecoration(
               hintText: "Enter you Email",
               prefixIcon: Icon(Icons.email_outlined),
               border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(20)
               )
             ),
           ),
           TextFormField(
             validator: (String? value){
               if(value == null || value.isEmpty){
                 return"Enter Password to continue";
               }
               if(value.length<6)
                 {
                   return "Password must be atleast 6 characters";
                 }
               return null;
             },
             obscureText: isObscured,
             decoration: InputDecoration(
                 hintText: "Enter you Password",
                 prefixIcon: Icon(Icons.lock_outlined),
                 suffixIcon: IconButton(onPressed: (){
                   setState(() {
                     isObscured = !isObscured;
                   });
                 }, icon: Icon(isObscured? Icons.visibility: Icons.visibility_off)),
                 border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(20)
                 )
             ),
           ),
           Align(
            alignment: Alignment.centerRight,
            child: Text("Forgot password?",style: TextStyle(color: Colors.purpleAccent,fontSize: 14),),
           ),
           SizedBox(
               height: 50,
               width: double.infinity,
               child: ElevatedButton(
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colors.teal,
                     foregroundColor: Colors.white,
                   ),
                   onPressed: (){
                     if(loginKey.currentState!.validate()){
                       print("Login success");
                     }
                   }, child: Text("LogIn",style: TextStyle(color: Colors.white,fontSize: 18),))),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text("Don't have an account?",style: TextStyle(color: Colors.black,fontSize: 14),),
               TextButton(onPressed: (){
                 Navigator.push(context, MaterialPageRoute(
                     builder: (context)=>SignUpPage()));
               }, child: Text("Sign Up")),
             ],
           ),
           Row(
             spacing: 10,
             children: [
               Expanded(
                 child: Divider(
                   thickness: 3,
                 ),
               ),
               Text("OR"),
               Expanded(
                 child: Divider(
                   thickness: 3,
                 ),
               ),
             ],
           ),
           Text("Continue with"),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             spacing: 10,
             children: [
               Image(image: AssetImage("assets/icons/google.png")),
               Image(image: AssetImage("assets/icons/fb.png")),
               Image(image: AssetImage("assets/icons/apple.png")),
             ],
           )
         ],
        ),
      ),
      ),
    );
  }
}

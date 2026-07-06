import 'package:flutter/material.dart';
import 'package:ui_app/screens/authentication/log_in_page.dart';

class SignUpPage extends StatefulWidget {
   SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool isObscured = false;
  bool isObscured1 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(padding: EdgeInsets.all(20),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 17,
        children: [
          TextFormField(
            decoration: InputDecoration(
              hintText: "Enter your name",
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
          ),
          TextFormField(
            decoration: InputDecoration(
              hintText: "Enter your Email",
              prefixIcon: Icon(Icons.email_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
          ),
          TextFormField(
            decoration: InputDecoration(
              hintText: "Enter your Mobile Number",
              prefixIcon: Icon(Icons.phone),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
          ),
          TextFormField(
            validator: (String? value){
              if(value == null || value.isEmpty){
                return"Enter a Password to continue";
              }
              if(value.length<6)
              {
                return "Password must be atleast 6 characters";
              }
              return null;
            },
            obscureText: isObscured,
            decoration: InputDecoration(
              hintText: "New password",
              prefixIcon: Icon(Icons.lock_outlined),
                suffixIcon: IconButton(
                    onPressed: (){
                  setState(() {
                    isObscured = !isObscured;
                  });
                }, icon: Icon(isObscured? Icons.visibility: Icons.visibility_off)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(17)
              )
            ),
          ),
          TextFormField(
            obscureText: isObscured1,
            decoration: InputDecoration(
              hintText: "Confirm password",
              prefixIcon: Icon(Icons.lock_outlined),
                suffixIcon: IconButton(onPressed: (){
                  setState(() {
                    isObscured1 = !isObscured1;
                  });
                }, icon: Icon(isObscured1? Icons.visibility: Icons.visibility_off)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(17)
              )
            ),
          ),

          SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  ),
                  onPressed: (){}, child: Text("Sign Up",style: TextStyle(color: Colors.white,fontSize: 18),))),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account?",style: TextStyle(color: Colors.black,fontSize: 14),),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(
                    builder: (context) => LogInPage()));
              }, child: Text("Login")),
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
    );
  }
}

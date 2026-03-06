import 'package:flutter/material.dart';
import 'package:untitled6/Home.dart';
import 'package:untitled6/Sign_up.dart';
import 'package:untitled6/Welcome.dart';

class LogIn extends StatefulWidget {
  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();

  GlobalKey<FormState> key = GlobalKey();

  bool m=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      body: Form(
        key: key,
        child: Center(
          child: Container(
            width: .infinity,
            height: .infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 10,
                top: 70,
                bottom: 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>Welcome()), (routes)=>false);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      'Welcome!',
                      style: TextStyle(fontWeight: .bold, fontSize: 40),
                    ),
                    Text(
                      'Sign in to continue.',
                      style: TextStyle(fontSize: 15, color: Colors.grey),
                    ),
                    SizedBox(height: 50),

                    TextFormField(
                      validator: (val) =>
                          (val!.isValidEmail()) ? null : 'Not Valid Email',
                      controller: controller,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.blueGrey[50],
                        hintText: 'Email',
                        helperStyle: TextStyle(color: Colors.black),
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: Colors.black,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.blueGrey.shade50,
                          ),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                      ),
                      enabled: true,
                    ),

                    SizedBox(height: 15),

                    TextFormField(
                      validator: (value) =>
                          (value!.length < 8) ? 'Not Valid Email' : null,
                      controller: controller1,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.blueGrey[50],
                        hintText: 'Password',
                        helperStyle: TextStyle(color: Colors.black),
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: Colors.black,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.blueGrey.shade50,
                          ),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        suffixIcon: IconButton(onPressed: (){
                          setState(() {
                            m=!m;
                          });
                        },icon: m ? Icon(Icons.visibility_off_outlined) :Icon(Icons.visibility_outlined)
                        )
                      ),
                      enabled: true,
                      obscureText: m ? true : false,
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 210),
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forget Password?',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: .bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    Align(
                      alignment: .center,
                      child: MaterialButton(
                        onPressed: () {
                          if(key.currentState!.validate()){
                            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>Home()), (routes)=>false);
                          }
                        },
                        color: Colors.deepPurple,
                        child: Text(
                          'LogIn',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: .bold,
                          ),
                        ),
                        minWidth: 150,
                        height: 45,
                        shape: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.deepPurple),
                        ),
                      ),
                    ),

                    SizedBox(height: 15,),

                    Row(
                      children: [
                        Expanded(child: Divider(endIndent: 10,)),
                        Text(
                          'or Social media login',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Expanded(child: Divider(indent: 10,)),
                      ],
                    ),
                    SizedBox(height: 30,),

                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.g_mobiledata_outlined,size: 70,color: Colors.red,),
                        SizedBox(width: 20,),
                        Icon(Icons.facebook_outlined,size: 45,color: Colors.blue,),
                        SizedBox(width: 20,),
                        Icon(Icons.apple_outlined,size: 50,color: Colors.black,),
                      ],
                    ),

                    SizedBox(height: 15,),

                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        SizedBox(width: 25,),
                        Text("Don't have an account?",style: TextStyle(color: Colors.black),),
                        SizedBox(width: 10,),
                        TextButton(onPressed: (){
                          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>SignUp()), (routes)=>false);
                        }, child: Text("Sign up",style: TextStyle(color: Colors.deepPurple,fontWeight: .bold),))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}



extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}

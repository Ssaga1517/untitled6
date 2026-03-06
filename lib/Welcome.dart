import 'package:flutter/material.dart';
import 'Log_in.dart';
import 'Sign_up.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      body: Center(
        child: Container(
          width: .infinity,
          height: 900,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 250, left: 30, right: 30),
            child: Column(
              children: [
                Icon(Icons.map, size: 160, color: Colors.deepPurple),
                SizedBox(height: 20),
                Text(
                  "Hello!",
                  style: TextStyle(fontWeight: .bold, fontSize: 30),
                ),
                SizedBox(height: 15),
                Text(
                  "Best Place to write life stories and share your",
                  style: TextStyle(color: Colors.grey, fontWeight: .bold),
                ),
                Text(
                  " journey experiences.",
                  style: TextStyle(color: Colors.grey, fontWeight: .bold),
                ),
                SizedBox(height: 30),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => LogIn()));
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                  color: Colors.deepPurple,
                  minWidth: 300,
                  height: 50,
                  child: Text(
                    "LOGEIN",
                    style: TextStyle(color: Colors.white, fontWeight: .bold),
                  ),
                ),
                SizedBox(height: 10),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => SignUp()));
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                    side: BorderSide(color: Colors.deepPurple, width: 2),
                  ),
                  color: Colors.white,
                  minWidth: 300,
                  height: 50,
                  child: Text(
                    "SIGNUP",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

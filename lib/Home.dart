import 'package:flutter/material.dart';
import 'Welcome.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Home',
          style: TextStyle(
            color: Colors.white,
            fontWeight: .bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: .infinity,
          height: 900,
          decoration: BoxDecoration(color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.only(top: 250),
            child: Column(
              children: [
                Icon(Icons.waving_hand, color: Colors.orange[100], size: 100),
                SizedBox(height: 10),
                Text(
                  'You are in!',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: .bold,
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 130, right: 130),
                  child: MaterialButton(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => Welcome()),
                        (routes) => false,
                      );
                    },
                    color: Colors.grey[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(30),
                    ),
                    height: 40,
                    child: Row(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.logout_outlined),
                        SizedBox(width: 10),
                        Text('Logout', style: TextStyle(color: Colors.black)),
                      ],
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

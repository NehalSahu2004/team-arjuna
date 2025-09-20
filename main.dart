import 'package:flutter/material.dart';
import 'secondPage.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GradientBackgroundPage(),
    );
  }
}

class GradientBackgroundPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFA5D6A7), // light green
              Color(0xFFB3E5FC), // light blue
            ],
          ),
        ),
        child: Stack(
          children: [
            // 🔹 Top image
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 70),
                child: Image.asset(
                  'assets/images/LOGO1.png',
                  width: 200,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // 🔹 Center box
            Align(
              alignment: Alignment.center,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 24),
                padding: EdgeInsets.all(50),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF08C593),
                      Color(0xFFCFE7B9),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "SELECT LANGUAGE ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text("Select your preferred language here :",
                    style: TextStyle(
                        fontSize: 15) ),
                    SizedBox(height: 20),
                    // if english is pressed then it will in english language
                    ElevatedButton(onPressed: () {
                      Navigator.push(
                        context,
                          MaterialPageRoute(builder: (context) => NextPage()),
                      );
                    }, child: Text("English")),
                    // if hindi is pressed then language will hindi
                    ElevatedButton(onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => NextPage())
                      );
                    }, child: Text("हिंदी")),
                  ],
                ),
              ),
            ),

            // 🔹 Bottom logo (move separately)
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            color: Colors.transparent,// background box (optional)
            padding: EdgeInsets.only(bottom: 40), // move just logo
            child: Image.asset(
              'assets/images/logoOfJharKhand2.png',
              width: 300,
              height: 200,
              fit: BoxFit.contain,
            ),
          ),
        ),

      ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  print("start here");
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    print("build method called");
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int number = 0; // 👈 initial value

  void increase() {
    setState(() {
      number++; // add 1
    });
  }

  void decrease() {
    setState(() {
      number--; // subtract 1
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "$number",
              style: TextStyle(fontSize: 40),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: increase,
                  child: Text("+"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: decrease,
                  child: Text("-"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
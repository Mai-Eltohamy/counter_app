import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int counter = 0;
  increment() {
    setState(() {
      counter++;
    });
  }

  decrement() {
    setState(() {
      if (counter > 0) {
        counter--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Counter App",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.blueAccent[100],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              child: Text(
                counter.toString(),
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.deepPurpleAccent,
            ),
            SizedBox(height: 40),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      increment();
                    },
                    child: Text("Add"),
                  ),
                  SizedBox(width: 30),
                  ElevatedButton(
                    onPressed: () {
                      decrement();
                    },
                    child: Text("sub"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

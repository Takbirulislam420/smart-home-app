import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Row(children: [Icon(Icons.menu),Icon(Icons.person)])),
          ],
        ),
      ),
    );
  }
}

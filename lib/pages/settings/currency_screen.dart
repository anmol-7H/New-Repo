import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Currency")),
      body: Center(child: Text("Coming Soon.",style: TextStyle(fontSize: 25),)),
    );
  }
}
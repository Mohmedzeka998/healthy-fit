import 'package:flutter/material.dart';

class FoodScanPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Food Scan'),
      ),

      body: const Center(
        child: Text(
          'Food Scan Page',
        ),
      ),
    );
  }
}
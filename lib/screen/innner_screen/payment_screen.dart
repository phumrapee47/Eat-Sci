import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.pink[100]!, Colors.pink[50]!]),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          // Payment method card
          Container(
            width: double.infinity,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.pink[200],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.pink[300]!, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, size: 30),
                Icon(Icons.image, size: 40),
              ],
            ),
          ),
          SizedBox(height: 20),
          // Payment details container
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.red[900],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.pink[100]!, Colors.pink[50]!],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          SizedBox(height: 40),
          // Profile avatar
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.pink[200],
              shape: BoxShape.circle,
              border: Border.all(color: Colors.pink[300]!, width: 3),
            ),
            child: Icon(Icons.person, size: 60, color: Colors.pink[800]),
          ),
          Spacer(),
          // Bottom sections
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.pink[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, size: 20),
                      Icon(Icons.image, size: 24),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.red[900],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.circle, color: Colors.pink, size: 12),
                  SizedBox(width: 5),
                  Text('สำหรับคำสั่งใน', style: TextStyle(fontSize: 12)),
                ],
              ),
              Text('อินเทอร์เนต', style: TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

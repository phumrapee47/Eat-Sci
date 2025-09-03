import 'package:eatatsci_project/screen/home_screen.dart';
import 'package:eatatsci_project/screen/innner_screen/dishinfo_screen.dart';
import 'package:eatatsci_project/screen/innner_screen/payment_screen.dart';
import 'package:eatatsci_project/screen/menu_screen.dart';
import 'package:eatatsci_project/screen/profile_screen.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 2; // Start with main page (index 2)

  final List<Widget> _pages = [
    MenuPage(),
    DishInfoScreen(),
    HomeScreen(),
    ProfileScreen(),
    PaymentScreen(),
  ];

  final List<String> _titles = [
    'menu',
    '3 Dish Info',
    'main',
    'profile',
    'grpayment',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Top navigation bar
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_titles.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  child: Text(
                    _titles[index],
                    style: TextStyle(
                      color: _currentIndex == index
                          ? Colors.orange
                          : Colors.grey,
                      fontSize: 16,
                      fontWeight: _currentIndex == index
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                );
              }),
            ),
          ),
          // Page content
          Expanded(child: _pages[_currentIndex]),
        ],
      ),
    );
  }
}

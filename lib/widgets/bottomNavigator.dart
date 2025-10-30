import 'package:flutter/material.dart';
import 'package:shop_now/screens/home.dart';
import 'package:shop_now/screens/profile.dart';
import 'package:shop_now/screens/cart.dart';

class BottomNavigator extends StatefulWidget {
  const BottomNavigator({super.key});

  @override
  State<BottomNavigator> createState() => _BottomNavigatorState();
}

class _BottomNavigatorState extends State<BottomNavigator> {
  int _selectedIndex = 0;

  // All pages you want to show
  final List<Widget> _pages = [
    HomeScreen(),
    CartScreen(),
    CartScreen(), // if this is a different screen, replace it
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: Container(
        height: 60,
        decoration: const BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {
                setState(() => _selectedIndex = 0);
              },
              icon: Icon(
                Icons.home,
                color: _selectedIndex == 0 ? Colors.orange : Colors.white,
                size: 35,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() => _selectedIndex = 1);
              },
              icon: Icon(
                Icons.favorite,
                color: _selectedIndex == 1 ? Colors.orange : Colors.white,
                size: 35,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() => _selectedIndex = 2);
              },
              icon: Icon(
                Icons.add_shopping_cart,
                color: _selectedIndex == 2 ? Colors.orange : Colors.white,
                size: 35,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() => _selectedIndex = 3);
              },
              icon: Icon(
                Icons.person,
                color: _selectedIndex == 3 ? Colors.orange : Colors.white,
                size: 35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

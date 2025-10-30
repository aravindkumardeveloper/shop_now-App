import 'package:flutter/material.dart';
import 'package:shop_now/widgets/bottomNavigator.dart';
import 'package:shop_now/widgets/drawer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      bottomNavigationBar: BottomNavigator(),
      appBar: AppBar(
        backgroundColor: const Color(0xffc9d5da),
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w500,color: Colors.blue,fontSize: 25.0)),
      ),
    );
  }
}

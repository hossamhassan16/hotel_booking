import 'package:flutter/material.dart';
import 'package:hotel_booking/owner/hotel_details.dart';
import 'package:hotel_booking/owner/owner_home.dart';

class OwnerNavigation extends StatefulWidget {
  const OwnerNavigation({super.key});

  @override
  State<OwnerNavigation> createState() => _OwnerNavigationState();
}

class _OwnerNavigationState extends State<OwnerNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const OwnerHomePage(),
    const HotelsDetails(), // إضافة فندق جديد
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        backgroundColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (int index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.hotel),
            label: 'My Hotels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add Hotel',
          ),
        ],
      ),
    );
  }
}

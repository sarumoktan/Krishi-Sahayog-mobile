import 'package:classwork_3/pages/bottom_page/areaofcircle_page.dart';
import 'package:classwork_3/pages/bottom_page/arithmetic_page.dart';
import 'package:classwork_3/pages/bottom_page/simpleinterest_page.dart';
import 'package:classwork_3/pages/bottom_page/studentdetail_page.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _bottomScreens = const [
    ArithmeticPage(),
    AreaofcirclePage(),
    SimpleinterestPage(),
    StudentdetailPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Classwork 3'),
        centerTitle: true,
      ),
      body: _bottomScreens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color.fromARGB(255, 175, 136, 182),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle),
            label: 'Area of circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'Simple Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Student Detail',
          ),
        ],
      ),
    );
  }
}
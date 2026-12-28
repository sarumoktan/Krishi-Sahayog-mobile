import 'package:flutter/widgets.dart';
import 'package:krishi_sahayog/pages/bottom_page/account_page.dart';
import 'package:krishi_sahayog/pages/bottom_page/chat_page.dart';
import 'package:krishi_sahayog/pages/bottom_page/home_page.dart';
import 'package:krishi_sahayog/pages/bottom_page/market_page.dart';

import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _Dashboard2PageState();
}

class _Dashboard2PageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  List<Widget> lstBottomScreen = [
    const HomePage(),
    const ChatPage(),
    const MarketPage(),
    const AccountPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Krishi Sahayog'), centerTitle: true),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'chat'),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'market'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'account'),
        ],
        backgroundColor: const Color.fromARGB(255, 238, 230, 239),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

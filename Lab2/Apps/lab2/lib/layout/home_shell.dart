import 'package:flutter/material.dart';
import 'package:lab2/pages/form_page.dart';
import 'package:lab2/pages/home_page.dart';
import 'package:lab2/pages/tabs_page.dart';
import 'package:lab2/widgets/end_drawer.dart';
import 'package:lab2/widgets/main_drawer.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _pages = [
    const HomeScreen(),
    const FormScreen(),
    const TabsScreen(), 
  ];

  void onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text('مشروع المحاضرة الثانية'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
        ],
      ),
      
      drawer: MainDrawer(onTapLink: onPageChanged),
      endDrawer: const EndDrawer(),

      body: SafeArea(
        child: _pages[_currentIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: onPageChanged,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.input), label: 'نموذج'),
          BottomNavigationBarItem(icon: Icon(Icons.tab), label: 'تبويبات'),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.indigo.shade50,
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.indigo,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: 'التبويب 1', icon: Icon(Icons.home)),
              Tab(text: 'التبويب 2', icon: Icon(Icons.star)),
              Tab(text: 'التبويب 3', icon: Icon(Icons.settings)),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: const [
              Center(child: Text('محتوى التبويب 1', style: TextStyle(fontSize: 18))),
              Center(child: Text('محتوى التبويب 2', style: TextStyle(fontSize: 18))),
              Center(child: Text('محتوى التبويب 3', style: TextStyle(fontSize: 18))),
            ],
          ),
        ),
      ],
    );
  }
}
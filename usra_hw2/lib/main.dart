import 'package:flutter/material.dart';

void main() {
  runApp(MyPropertiesApp());
}

class MyPropertiesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ============================
      // 15 خصائص لـ MaterialApp
      // ============================
      title: 'Properties Demo',                  // 1
      debugShowCheckedModeBanner: false,         // 2
      theme: ThemeData(primarySwatch: Colors.teal), // 3
      darkTheme: ThemeData.dark(),               // 4
      themeMode: ThemeMode.light,                // 5

      // ❌ لا نستخدم home + initialRoute مع بعض
      // ❌ لذلك نزيل home
      initialRoute: '/',                         // 6

      routes: {                                  // 7
        '/': (_) => PropertiesHomePage(),
        '/second': (_) => SecondPage(),
      },

      navigatorKey: GlobalKey<NavigatorState>(), // 8
      scaffoldMessengerKey: GlobalKey<ScaffoldMessengerState>(), // 9
      supportedLocales: [Locale('en'), Locale('ar')], // 10
      locale: Locale('en'),                      // 11
      builder: (context, child) => child!,       // 12
      scrollBehavior: ScrollBehavior(),          // 13
      onGenerateRoute: null,                     // 14
      onUnknownRoute: (_) => MaterialPageRoute(  // 15
        builder: (context) => Scaffold(
          body: Center(child: Text("Page Not Found")),
        ),
      ),
    );
  }
}

class PropertiesHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ============================
      // 15 خصائص لـ Scaffold
      // ============================
      appBar: AppBar(title: Text("Scaffold & Container")),  // 1
      backgroundColor: Colors.grey[200],                   // 2
      drawer: Drawer(child: Center(child: Text("Drawer"))), // 3
      endDrawer: Drawer(child: Center(child: Text("End Drawer"))), // 4
      floatingActionButton: FloatingActionButton(           // 5
        onPressed: () {
          Navigator.pushNamed(context, '/second');
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat, // 6
      bottomNavigationBar: BottomNavigationBar(      // 7
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
      resizeToAvoidBottomInset: true,              // 8
      primary: true,                               // 9
      extendBody: false,                           // 10
      extendBodyBehindAppBar: false,               // 11
      persistentFooterButtons: [                   // 12
        Text("Footer"),
      ],
      bottomSheet: Container(                       // 13
        height: 30,
        color: Colors.teal,
        child: Center(child: Text("Bottom Sheet Example")),
      ),
      restorationId: "scaffold_demo",              // 14
      drawerEnableOpenDragGesture: true,           // 15

      body: Center(
        child: Container(
          // ============================
          // 15 خصائص لـ Container
          // ============================
          width: 200,                          // 1
          height: 200,                         // 2
          alignment: Alignment.center,         // 3
          padding: EdgeInsets.all(20),         // 4
          margin: EdgeInsets.all(20),          // 5

          decoration: BoxDecoration(           // 6
            color: Colors.blue,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.grey,
                blurRadius: 10,                // 7
                spreadRadius: 2,               // 8
                offset: Offset(4, 4),          // 9
              ),
            ],
          ),

          transform: Matrix4.rotationZ(0.03),  // 10

          child: Text(
            "Container Demo",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),                                    // 11

          constraints: BoxConstraints(           // 12
            minHeight: 100,
            maxHeight: 300,
          ),

          clipBehavior: Clip.antiAlias,          // 13
          foregroundDecoration: BoxDecoration(   // 14
            border: Border.all(color: Colors.red, width: 1),
          ),
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Page")),
      body: Center(
        child: Text("Welcome to Second Page"),
      ),
    );
  }
}

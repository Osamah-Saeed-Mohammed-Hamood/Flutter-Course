import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const MyHomePage(title:'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('الواجهة الرئيسية'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'مرحباً بك',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
              ),
              ListTile(
                leading: Icon(
                  Icons.home,
                ),
                title: Text('الصفحة الرئيسية'),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.settings,
                ),
                title: Text('الاعدادات'),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.logout,
                ),
                title: Text('تسجيل الخروج'),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[const Text('قيمة العداد الحالية هي :'),
          Text('$_counter',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
          )
          ),
          ElevatedButton(
            onPressed: _incrementCounter,
            child: const Icon(Icons.add),
            ),
          Text(
            'فلاتر: اطار عمل متقاطع المنصات ',
            textAlign: TextAlign.justify,
            style: const TextStyle(
              color: Color(0xff1e88e5),
              fontSize: 18.0,
              fontStyle: FontStyle.italic,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Icon(
            Icons.school,
            size: 50.0,
            color: Colors.deepPurple,
          ),
          Image.asset(
            'assets/Google-flutter-logo.jpg',
            width: 100,
            height: 100,
            fit: BoxFit.contain,
          ),
          Container(
            height: 120,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
            decoration: BoxDecoration(
              color: Colors.lightBlue[100],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
                topRight: Radius.circular(5),
                bottomLeft: Radius.circular(5),
              ),
              border: Border.all(
                color: Colors.blue.shade700,
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: const Offset(4, 4)
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,

            children: <Widget>[
              const Icon(
                Icons.thumb_up,
              ),
              const Expanded(
                child: Padding(padding: EdgeInsets.symmetric(horizontal: 8.0),
                child:  Text(
                  'مساحة مرنة للعنصر',
                  textAlign:TextAlign.center
                ),
                ),
              ),
              const Icon(Icons.comment),
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: const Text('تمدد العنصر على المساحة المتاحة')
                  ),
              )
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'أسامة سعيد',
                style: TextStyle(
                  fontSize: 16,
                ),
                ),
                const SizedBox(height: 10,),
                ElevatedButton(onPressed: (){}, child: const Text('تحرير'))
            ],
          )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
        ),
    );
  }
}
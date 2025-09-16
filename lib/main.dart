import 'package:flutter/material.dart';
import 'package:website/About.dart';
import 'package:website/Account.dart';
import 'package:website/Categories.dart';
import 'package:website/Contact.dart';
import 'package:website/Home.dart';
import 'package:website/Login.dart';
import 'package:website/News.dart';
import 'package:website/PersonsList.dart';
import 'package:website/Register.dart';
import 'package:website/Setting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  static bool Light = true;
  static late MyAppState instance;

  void ChangeTheme() {
    setState(() {
      if (Light == true) {
        Light = false;
      } else {
        Light = true;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    instance = this;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop',
      theme: Light ? ThemeData.light() : ThemeData.dark(),
      // ThemeData(
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      // ),
      home: const MyHomePage(title: 'Online shop'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  static bool IsAdminLoggedIn = false;
  static bool IsUserLoggedIn = false;

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static int _SelectedItem = 0;
  static String _CurrentTitle = 'Home';

  final List<Widget> _Pages = [
    Home(),
    Categories(),
    News(),
    Account(),
    Setting(),
    About(),
  ];

  final List<String> _Titles = [
    'Home',
    'Categories',
    'News',
    'Account',
    'Setting',
  ];

  void ChangeIndex(int index) {
    setState(() {
      _SelectedItem = index;
      _CurrentTitle = _Titles[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.

    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(_CurrentTitle),
      ),
      body: _Pages.elementAt(_SelectedItem),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            backgroundColor: Colors.green,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
            backgroundColor: Colors.amber,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'News',
            backgroundColor: Colors.red,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',
            backgroundColor: Colors.lime,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Setting',
            backgroundColor: Colors.blue,
          ),
        ],
        type: BottomNavigationBarType.shifting,
        currentIndex: _SelectedItem,
        onTap: ChangeIndex,
        selectedItemColor: Colors.black,
        iconSize: 30,
        elevation: 5,
      ),
      drawer: Drawer(
        child: ListView(
          children: <Widget>[
            Image.asset('assets/images/shop.jpg', width: 300, height: 300),
            if(MyHomePage.IsAdminLoggedIn)
              ElevatedButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => Personslist()));
              }, 
              child: Text('Users information'),
              ),
              if(MyHomePage.IsAdminLoggedIn == false && MyHomePage.IsUserLoggedIn == false)
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Register()),
                );
              },
              child: Text('Register'),
            ),
            if(MyHomePage.IsAdminLoggedIn == false && MyHomePage.IsUserLoggedIn == false)
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              child: Text('Login'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _SelectedItem = 0;
                });
              },
              child: Text('Home'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _SelectedItem = 1;
                });
              },
              child: Text('Categories'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _SelectedItem = 2;
                });
              },
              child: Text('News'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _SelectedItem = 3;
                });
              },
              child: Text('Account'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _SelectedItem = 4;
                });
              },
              child: Text('Setting'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => About()),
                );
              },
              child: Text('About us'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Contact()),
                );
              },
              child: Text('Contact us'),
            ),
            if(MyHomePage.IsAdminLoggedIn || MyHomePage.IsUserLoggedIn)
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Log out'),
                      content: const Text('You logged out!'),
                      actions: <Widget>[
                        ElevatedButton(
                          onPressed: () {
                            MyHomePage.IsUserLoggedIn = false;
                            MyHomePage.IsAdminLoggedIn = false;
                            for(int i = 0; i < Register.persons.length; i++){
                              Register.persons[i].IsActive = false;
                            }
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        MyHomePage(title: 'Online shop'),
                              ),
                            );
                          },
                          child: Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text('Log out'),
            ),
          ]
        ),
      ),
    );
  }
}

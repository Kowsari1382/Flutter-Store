import 'package:flutter/material.dart';
import 'package:website/Person.dart';
import 'package:website/main.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  static List<Person> persons = [];

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  String username = '';
  String password = '';
  String email = '';
  int number = 0;
  bool isadmin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text('Register'),
      ),
      body: Center(
        child: Container(
          width: 600,
          height: 300,
          color: const Color.fromARGB(255, 253, 210, 80),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text('Register form'),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Username',
                  hintText: 'Enter your name here',
                ),
                onChanged: (value) {
                  username = value;
                },
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Password',
                  hintText: 'Enter your password here',
                ),
                onChanged: (value) {
                  password = value;
                },
                obscureText: true,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Email',
                  hintText: 'Enter your email here',
                ),
                onChanged: (value) {
                  email = value;
                },
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Number',
                  hintText: 'Enter your number here',
                ),
                onChanged: (value) {
                  number = int.parse(value);
                },
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Admin',
                  hintText: 'Do you want to be admin?',
                ),
                onChanged: (value) {
                  isadmin = bool.parse(value);
                },
              ),
              ElevatedButton(
                onPressed: () {
                  MyHomePage.IsUserLoggedIn = false;
                  MyHomePage.IsAdminLoggedIn = false;
                  Register.persons.add(
                    new Person(username, password, email, number, isadmin, true),
                  );
                  for(int i = 0; i < Register.persons.length - 1; i++){
                    Register.persons[i].IsActive = false;
                  }
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Welcome to your shop'),
                        content: const Text('Lets go!'),
                        actions: <Widget>[
                          ElevatedButton(
                            onPressed: () {
                              if (isadmin) {
                                MyHomePage.IsAdminLoggedIn = true;
                              }
                              if (!isadmin) {
                                MyHomePage.IsUserLoggedIn = true;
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
                child: Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

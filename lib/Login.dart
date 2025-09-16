import 'package:flutter/material.dart';
import 'package:website/Register.dart';
import 'package:website/main.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String username = '';
  String password = '';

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
        title: Text('Login'),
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
              Text('Login form'),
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
              ElevatedButton(
                onPressed: () {
                  for (int i = 0; i < Register.persons.length; i++) {
                    if (username == Register.persons[i].Username &&
                        password == Register.persons[i].Password) {
                      if (Register.persons[i].IsAdmin == true) {
                        MyHomePage.IsAdminLoggedIn = true;
                        MyHomePage.IsUserLoggedIn = false;
                      }
                      if (Register.persons[i].IsAdmin == false) {
                        MyHomePage.IsUserLoggedIn = true;
                        MyHomePage.IsAdminLoggedIn = false;
                      }
                      for(int j = 0; j < Register.persons.length; j++){
                        Register.persons[j].IsActive = false;
                      }
                      Register.persons[i].IsActive = true;
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text('Welcome back'),
                            content: Text('You Logged in!'),
                            actions: <Widget>[
                              ElevatedButton(
                                onPressed: () {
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
                    }
                  }
                },
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

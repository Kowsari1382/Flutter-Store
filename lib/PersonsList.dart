import 'package:flutter/material.dart';
import 'package:website/Person.dart';
import 'package:website/Register.dart';

class Personslist extends StatefulWidget {
  const Personslist({super.key});

  @override
  State<Personslist> createState() => _PersonslistState();
}

class _PersonslistState extends State<Personslist> {
  @override
  Widget build(BuildContext context) {
    List<Person>? persons = [];
    for (int i = 0; i < Register.persons.length; i++) {
      persons.add(Register.persons[i]);
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Users information'),
      ),
      body: Center(
        child: ListView(
          children: <Widget>[
            for (int i = 0; i < persons.length; i++)
            Container(
              color: Colors.amber,
              width: 1000,
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Text('Username: ' + persons[i].Username.toString()),
                  SizedBox(width: 50, height: 50),
                  Text('Password: ' + persons[i].Password.toString()),
                  SizedBox(width: 50, height: 50),
                  Text('Email: ' + persons[i].Email.toString()),
                  SizedBox(width: 50, height: 50),
                  Text('Number: ' + persons[i].Number.toString()),
                  SizedBox(width: 50, height: 50),
                  persons[i].IsAdmin!
                      ? Text('It is a admin.')
                      : Text('It is a user..'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

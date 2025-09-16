import 'package:flutter/material.dart';
import 'package:website/Person.dart';
import 'package:website/Register.dart';
import 'package:website/main.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    Person? person;
    for (int i = 0; i < Register.persons.length; i++) {
      if (Register.persons[i].IsActive == true) {
        person = Register.persons[i];
        break;
      }
    }
    return (MyHomePage.IsUserLoggedIn || MyHomePage.IsAdminLoggedIn)
        ? Center(
          child: Container(
            width: 500,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text('Your username: ' + person!.Username!),
                Text('Your password: ' + person.Password!),
                Text('Your email: ' + person.Email!),
                Text('Your number:' + person.Number!.toString()),
                person.IsAdmin!
                    ? Text('You are admin.')
                    : Text('You are user.'),
              ],
            ),
          ),
        )
        : Center(
          child: Container(
            width: 500,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[Text('You did not log in yet!')],
            ),
          ),
        );
  }
}

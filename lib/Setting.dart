import 'package:flutter/material.dart';
import 'package:website/main.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          ElevatedButton(
            onPressed: () {
              MyAppState.instance.ChangeTheme();
          }, 
          child: Text('Light/Dark mode')
          ),
        ],
      ),
    );
  }
}

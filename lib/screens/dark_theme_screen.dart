import 'package:flutter/material.dart';

class DarkThemeScreen extends StatefulWidget {
  @override
  State<DarkThemeScreen> createState() => _DarkThemeScreenState();
}

class _DarkThemeScreenState extends State<DarkThemeScreen> {
  bool dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: dark ? ThemeData.dark() : ThemeData.light(),

      home: Scaffold(
        appBar: AppBar(title: Text("Dark Theme")),
        body: Center(
          child: Switch(
            value: dark,
            onChanged: (v) {
              setState(() {
                dark = v;
              });
            },
          ),
        ),
      ),
    );
  }
}

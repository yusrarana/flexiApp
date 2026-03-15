import 'package:flutter/material.dart';

class LocalizationScreen extends StatefulWidget {
  @override
  State<LocalizationScreen> createState() => _LocalizationScreenState();
}

class _LocalizationScreenState extends State<LocalizationScreen> {
  String language = "en";

  String getText() {
    if (language == "en") {
      return "Hello, Welcome to FlexiApp";
    } else {
      return "سلام، فلیکسی ایپ میں خوش آمدید";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Localization")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              getText(),
              style: TextStyle(fontSize: 22),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 40),

          ElevatedButton(
            onPressed: () {
              setState(() {
                language = "en";
              });
            },
            child: Text("English"),
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                language = "ur";
              });
            },
            child: Text("Urdu"),
          ),
        ],
      ),
    );
  }
}

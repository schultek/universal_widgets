import 'package:flutter/material.dart';
import 'package:universal_widgets/flutter.dart';

import 'widgets/my_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(colorScheme: ColorScheme.fromSeed(seedColor: Colors.white)),
      home: Scaffold(
        body: Container(width: double.infinity, child: MyUniversalWidget().toFlutter()),
      ),
    );
  }
}

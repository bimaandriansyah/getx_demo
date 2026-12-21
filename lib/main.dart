import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'modules/counter/views/counter_page.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Demo GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF4E7A00)),
      home: const CounterPage(),
    );
  }
}

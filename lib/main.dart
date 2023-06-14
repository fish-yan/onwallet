import 'package:flutter/material.dart';
import 'package:onto/Tab/onto_tabbar.dart';
import 'package:onto/Utils/onto_appTheme.dart';
import 'package:onto/Utils/yh_sizeFit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    YHSizeFit.initlize();
    return MaterialApp(
      title: 'ONTO Wallet',
      theme: ONTOTheme.normalTheme,
      darkTheme: ONTOTheme.darkTheme,
      routes: AppRoute.routes,
      home: const ONTOTaBar(),
    );
  }
}

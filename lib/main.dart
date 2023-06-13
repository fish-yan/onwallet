import 'package:flutter/material.dart';
import 'package:onto/Tab/onto_tabbar.dart';
import 'package:onto/Utils/onto_appTheme.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'Account/onto_importAccountVC.dart';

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
      title: 'Flutter Demo',
      theme: ONTOTheme.normalTheme,
      darkTheme: ONTOTheme.darkTheme,
      routes: {
        "ontoimportAccount": (ctx) => const ONTOImportAccountVC(),
      },
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'ONTO Wallet',
      home: ONTOTaBar(),
    );
  }
}

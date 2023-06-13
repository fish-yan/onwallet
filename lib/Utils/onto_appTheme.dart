import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:onto/Account/onto_importAccountVC.dart';

class ONTOTheme {
  //模式判定
  String get model {
    if (kReleaseMode) {
      return "release";
    } else {
      return "debug";
    }
  }

  static final ThemeData normalTheme = ThemeData(
      primarySwatch: Colors.pink,
      primaryColor: Colors.white,
      appBarTheme: AppBarTheme(backgroundColor: Colors.red),
      canvasColor: const Color.fromRGBO(255, 254, 222, 1),
      fontFamily: "Poppins-Medium",
      textTheme: const TextTheme(
        bodyText1: TextStyle(fontSize: 16, color: Colors.black),
        bodyText2: TextStyle(fontSize: 14),
      ));

  // 3.暗黑模式
  static const Color darkTextColors = Colors.green;
  static final ThemeData darkTheme = ThemeData(
      primarySwatch: Colors.grey,
      primaryColor: Colors.red,
      textTheme: const TextTheme(
          bodyText1: TextStyle(fontSize: 16, color: Colors.white)));
}

class AppRoute {
  static final routes = {
    "ontoimportAccount": (ctx) => const ONTOImportAccountVC(),
  };
}

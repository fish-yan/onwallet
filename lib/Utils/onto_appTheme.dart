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
      appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28)),
      colorScheme: const ColorScheme.light().copyWith(
        background: const Color(0xfff8f8f8),
        primary: Colors.black,
      ),
      fontFamily: "Poppins-Medium",
      textTheme: const TextTheme(
        bodyText1: TextStyle(fontSize: 16, color: Colors.black),
        bodyText2: TextStyle(fontSize: 14),
      ));

  // 3.暗黑模式
  static const Color darkTextColors = Colors.green;
  static final ThemeData darkTheme = ThemeData(
      appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff171717),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28)),
      colorScheme: const ColorScheme.dark().copyWith(
        background: const Color(0xff171717),
        primary: Colors.black,
      ),
      textTheme: const TextTheme(
          bodyText1: TextStyle(fontSize: 16, color: Colors.white)));
}

class AppRoute {
  static final routes = {
    ONTOImportAccountVC.accountRoute: (ctx) => const ONTOImportAccountVC(),
  };
}

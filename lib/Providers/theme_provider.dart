import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:onto/Cache/onto_cache.dart';
import '../Utils/onto_common.dart';

class ThemeProvider extends ChangeNotifier {
  late ThemeMode _themeMode;

  bool isDarkModel() {
    ThemeMode themeMode = getThemeModel();
    if (themeMode == ThemeMode.system) {
      return SchedulerBinding.instance.window.platformBrightness ==
          Brightness.dark;
    }
    return themeMode == ThemeMode.dark;
  }

  ///获取当前样式
  ThemeMode getThemeModel() {
    var theme = ONTOCache.getInstance().get(themeCache);
    if (theme is String) {
      switch (theme) {
        case 'dark':
          _themeMode = ThemeMode.dark;
          break;
        case 'System':
          _themeMode = ThemeMode.system;
          break;
        default:
          _themeMode = ThemeMode.light;
          break;
      }
      return _themeMode;
    }
    return ThemeMode.light;
  }

  ///设置主题
  void setTheme(ThemeMode themeMode) {
    print('模式名字 ${themeMode.name}');
    ONTOCache.getInstance().setString(themeCache, themeMode.name);
    notifyListeners();
  }

  ///获取主题
  ThemeData getTheme({bool isDart = false}) {
    return ThemeData(
      appBarTheme: AppBarTheme(
          backgroundColor: isDart ? const Color(0xff171717) : Colors.white,
          elevation: 0,
          iconTheme: isDart
              ? const IconThemeData(color: Colors.white)
              : const IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
              color: isDart ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 28,
              fontFamily: "Poppins-Medium")),
      // colorScheme: const ColorScheme.dark().copyWith(
      //   background: const Color(0xff171717),
      //   primary: Colors.red,
      // ),
      fontFamily: "Poppins-Medium",
      brightness: isDart ? Brightness.dark : Brightness.light,

      iconTheme: isDart
          ? const IconThemeData(color: Colors.white)
          : const IconThemeData(color: Colors.black),

      ///App主题颜色 appbar
      primaryColor: isDart ? Colors.black : Colors.green,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:
            isDart ? const Color.fromRGBO(33, 32, 37, 1) : Colors.white,
        selectedItemColor: Colors.red,
        unselectedItemColor: isDart ? Colors.white : Colors.black,
      ),

      ///页面背景颜色
      scaffoldBackgroundColor:
          isDart ? const Color.fromRGBO(33, 32, 37, 1) : Colors.white,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/foundation.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';
import '../Account/onto_importAccountVC.dart';

///用作模式切换
const String themeCache = 'ONTOTheme';

///主色调
const MaterialColor themewhite = MaterialColor(
  0xFFFFFFFF,
  <int, Color>{
    50: Color(0xFFFFFFFF),
    100: Color(0xFFFFFFFF),
    200: Color(0xFFFFFFFF),
    300: Color(0xFFFFFFFF),
    400: Color(0xFFFFFFFF),
    500: Color(0xFFFFFFFF),
    600: Color(0xFFFFFFFF),
    700: Color(0xFFFFFFFF),
    800: Color(0xFFFFFFFF),
    900: Color(0xFFFFFFFF),
  },
);

class AppRoute {
  static final routes = {
    ONTOImportAccountVC.accountRoute: (ctx) => const ONTOImportAccountVC(),
    ONTOAssetDetailPage.assetDetailPage: (ctx) => ONTOAssetDetailPage(),
  };
}

//模式判定
String get model {
  if (kReleaseMode) {
    return "release";
  } else {
    return "debug";
  }
}

void showToast(String msg) {
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.black.withOpacity(0.6),
      textColor: Colors.white);
}

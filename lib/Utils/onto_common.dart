import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/foundation.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';
import '../Account/onto_import_account_page.dart';

///用作模式切换
const String themeCache = 'ONTOTheme';
const String walletsCache = 'ONTOWalletCache1';

class AppRoute {
  static final routes = {
    ONTOImportAccountVC.accountRoute: (ctx) => const ONTOImportAccountVC(),
    ONTOAssetDetailPage.assetDetailPage: (ctx) => const ONTOAssetDetailPage(),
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

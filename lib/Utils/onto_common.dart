import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';
import 'package:onto/Tab/onto_tabbar.dart';
import '../Account/onto_import_account_page.dart';

///用作模式切换
const String themeCache = 'ONTOTheme';
const String walletsCache = 'ONTOWalletCache5';

class AppRoute {
  static final routes = {
    ONTOTaBar.homePage: (ctx) => const ONTOTaBar(),
    ONTOImportAccountVC.accountRoute: (ctx) => const ONTOImportAccountVC(),
    ONTOAssetDetailPage.assetDetailPage: (ctx) => const ONTOAssetDetailPage(),
    // ONTOTokenSendPage.tokensendPage: (ctx) => const ONTOTokenSendPage(),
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

Widget platformIndicator() {
  return Center(
      child: Platform.isIOS
          ? const CircularProgressIndicator()
          : const CupertinoActivityIndicator());
}

///获取route传递的参数
T getArguments<T>(BuildContext context) {
  return ModalRoute.of(context)?.settings.arguments as T;
}

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';
import 'package:onto/Chain/onto_add_chain_page.dart';
import 'package:onto/Tab/onto_tabbar.dart';
import '../Account/onto_import_account_page.dart';

///用作模式切换
const String themeCache = 'ONTOTheme';

///钱包存储
const String walletsCache = 'ONTOWalletCache6';
const String activeWalletId = 'ONTOWalletActiveID';
const String authIcon = 'assets/images/avatar.png';

///路由
class AppRoute {
  static final routes = {
    ONTOTaBar.homePage: (ctx) => const ONTOTaBar(),
    ONTOImportAccountVC.accountRoute: (ctx) => const ONTOImportAccountVC(),
    ONTOAssetDetailPage.assetDetailPage: (ctx) => const ONTOAssetDetailPage(),
    ONTOAddChainPage.addChainRoute: (ctx) => const ONTOAddChainPage(),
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

///toast
void showToast(String msg) {
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.black.withOpacity(0.6),
      textColor: Colors.white);
}

//loading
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

List<String> getDefaultChainList() {
  final chain = ONTOChainModel(
          chain: 'fantom', erc20type: 'frc20', chainID: '250', address: '')
      .toJson();
  List<String> chains = [chain];
  return chains;
}

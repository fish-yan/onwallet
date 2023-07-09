import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Utils/onto_common.dart';

class ONTOWalletsaManger {
  List<ONTOWalletModel> wallets = [];
  late List<Map<String, dynamic>> localChains;
  ONTOWalletModel? activeWallet;
  static ONTOWalletsaManger? _instance;
  ONTOWalletsaManger._internal() {
    _instance = this;
    getLocalChains();
  }
  factory ONTOWalletsaManger() => _instance ?? ONTOWalletsaManger._internal();

  ONTOWalletModel? getActiveWallet() {
    if (wallets.isNotEmpty) {
      wallets.clear();
    }
    String? activeId = ONTOCache.getInstance().getString('ONTOWalletActiveID');
    var walletsAr = ONTOCache.getInstance().getStringList(walletsCache);

    if (walletsAr is List<String>) {
      for (var element in walletsAr) {
        ONTOWalletModel walletV = ONTOWalletModel.fromJson(element);
        if (walletV.activiteID == activeId) {
          activeWallet = walletV;
        }
        wallets.add(walletV);
      }

      if (activeWallet == null && wallets.isNotEmpty) {
        activeWallet = wallets.first;
        print("activeId: $activeId");
      }
      return activeWallet;
    }
    return null;
  }

  getLocalChains() async {
    String jsonstring = await rootBundle.loadString("assets/chains.json");
    final result = jsonDecode(jsonstring);
    localChains = List<Map<String, dynamic>>.from(result);
  }

  // List<ONTOWalletModel>? getAllWallets() {
  //   var walletsAr = ONTOCache.getInstance().getStringList(walletsCache);

  //   if (walletsAr is List<String>) {
  //     List<ONTOWalletModel> wallets = walletsAr.map((element) {
  //       return ONTOWalletModel.fromJson(element);
  //     }).toList();
  //     return wallets;
  //   }
  //   return null;
  // }
}

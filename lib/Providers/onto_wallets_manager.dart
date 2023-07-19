import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Providers/onto_cache_manager.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:bip39/bip39.dart' as bip39;
import 'package:bip32/bip32.dart' as bip32;
import 'package:web3dart/crypto.dart';
import 'package:web3dart/web3dart.dart';

class ONTOWalletsaManger {
  ///所有钱包
  List<ONTOWalletModel> wallets = [];

  ///本地配置chains
  late List<Map<String, dynamic>> localChains;

  ///当前选中钱包
  ONTOWalletModel? activeWallet;

  ///单例
  static ONTOWalletsaManger? _instance;

  ONTOWalletsaManger._internal() {
    _instance = this;
    getLocalChains();
  }
  factory ONTOWalletsaManger() => _instance ?? ONTOWalletsaManger._internal();

  ///获取当前选中wallet
  ONTOWalletModel? getActiveWallet() {
    if (wallets.isNotEmpty) {
      wallets.clear();
    }
    String? activeId = ONTOCache.getInstance().getString(activeWalletId);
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
      }
      return activeWallet;
    }
    return null;
  }

  ///获取本地chainJson数据
  getLocalChains() async {
    String jsonstring = await rootBundle.loadString("assets/chains.json");
    final result = jsonDecode(jsonstring);
    localChains = List<Map<String, dynamic>>.from(result);
  }

  ///创建EVM钱包
  ONTOWalletModel? createWallet(String mnemonic, String name, String password) {
    ONTOWalletModel? cuWallet =
        ONTOCacheManager.getWalletWithMnemonic(mnemonic: mnemonic);
    if (cuWallet != null) {
      showToast('钱包已经存在了');
      return null;
    }
    String seed = bip39.mnemonicToSeedHex(mnemonic);
    var root = bip32.BIP32.fromSeed(hexToBytes(seed));
    var child = root.derivePath("m/44'/60'/0'/0/0");
    String privateKey = '0x${bytesToHex(child.privateKey!.toList())}';
    EthPrivateKey credentials = EthPrivateKey.fromHex(privateKey);
    EthereumAddress address = credentials.address;
    print('地址: $address');
    Wallet wallet = Wallet.createNew(credentials, password, Random());
    ONTOWalletModel walletModel = ONTOWalletModel(
        walletName: name,
        evmAddress: address.toString(),
        mnemonic: mnemonic,
        privateKey: privateKey,
        keystore: wallet.toJson(),
        password: password);
    activeWallet = walletModel;
    ONTOCacheManager.saveWallet(walletModel);
    return walletModel;
  }
}

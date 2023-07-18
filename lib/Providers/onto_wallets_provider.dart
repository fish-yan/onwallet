import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Providers/onto_wallets_manager.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Asset/onto_asset_net.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:web3dart/web3dart.dart';
import 'package:bip39/bip39.dart' as bip39;
import 'package:bip32/bip32.dart' as bip32;
import 'package:web3dart/crypto.dart';

class ONOTWalletsProvider extends ChangeNotifier {
  ONTOWalletModel? currentwallet;
  ONTOHomeModel? homeModel;

  getCurrentWallet() {
    currentwallet = ONTOWalletsaManger().getActiveWallet();
    if (currentwallet == null) {
      notifyListeners();
    } else {
      getListData(currentwallet);
    }
  }

  void addChain() {
    print('添加链');
    // notifyListeners();
  }

  void importMnemonicWallet(String mnemonic, String name, String password) {
    ///what behave scatter round just zone bike antique lab seek suspect tilt
    /// choice cousin pink square cloud love tank unfair industry state more front
    // mnemonic =
    //     'choice cousin pink square cloud love tank unfair industry state more front';
    String seed = bip39.mnemonicToSeedHex(mnemonic);
    var root = bip32.BIP32.fromSeed(hexToBytes(seed));
    var child = root.derivePath("m/44'/60'/0'/0/0");
    String privateKey = '0x${bytesToHex(child.privateKey!.toList())}';
    EthPrivateKey credentials = EthPrivateKey.fromHex(privateKey);
    EthereumAddress address = credentials.address;
    print('地址: $address');
    Wallet wallet = Wallet.createNew(credentials, password, Random());

    final chain = ONTOChainModel(
            chain: 'fantom',
            erc20type: 'frc20',
            chainID: '250',
            address: address.toString())
        .toJson();
    List<String> chains = [chain];
    ONTOWalletModel walletModel = ONTOWalletModel(
        walletName: name,
        evmAddress: address.toString(),
        mnemonic: mnemonic,
        privateKey: privateKey,
        keystore: wallet.toJson(),
        password: password,
        chains: chains);

    ONTOCache.getInstance()
        .setString('ONTOWalletActiveID', walletModel.activiteID);
    List<String>? exitsWallets =
        ONTOCache.getInstance().getStringList(walletsCache);
    if (exitsWallets == null) {
      List<String> wallets = [walletModel.toJson()];
      ONTOCache.getInstance().setStringList(walletsCache, wallets);
      showToast('添加成功');
      getCurrentWallet();
    } else {
      bool isexit = false;
      for (var element in exitsWallets) {
        ONTOWalletModel wallet = ONTOWalletModel.fromJson(element);
        if (wallet.mnemonic == mnemonic) {
          isexit = true;
          showToast('钱包已经存在了');
          break;
        }
      }
      if (!isexit) {
        exitsWallets.add(walletModel.toJson());
        ONTOCache.getInstance().setStringList(walletsCache, exitsWallets);
        getCurrentWallet();
      }
    }
  }

  void createWallet(String name, String password) {
    String mnemonic = bip39.generateMnemonic();
    importMnemonicWallet(mnemonic, name, password);
  }

  ///请求数据
  getListData(ONTOWalletModel? walletmodel) {
    if (walletmodel != null) {
      ONTOAssetNet.getListData(walletmodel).then((value) {
        homeModel = value;
        notifyListeners();
      });
    }
  }
}

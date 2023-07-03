import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Account/onto_wallets_manager.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:web3dart/web3dart.dart';
import 'package:bip39/bip39.dart' as bip39;
import 'package:bip32/bip32.dart' as bip32;
import 'package:web3dart/crypto.dart';

class ONOTWalletsProvider extends ChangeNotifier {
  ONTOWalletModel? currentwallet;

  ONTOWalletModel? getCurrentWallet() {
    currentwallet = ONTOWalletsaManger().currentwallet;
    return currentwallet;
  }

  void addChain() {
    print('添加链');
    // notifyListeners();
  }

  void importMnemonicWallet(String mnemonic, String name, String password) {
    ///what behave scatter round just zone bike antique lab seek suspect tilt
    /// choice cousin pink square cloud love tank unfair industry state more front
    mnemonic =
        'choice cousin pink square cloud love tank unfair industry state more front';
    String seed = bip39.mnemonicToSeedHex(mnemonic);
    print('seed====    $seed');
    var root = bip32.BIP32.fromSeed(hexToBytes(seed));
    var child = root.derivePath("m/44'/60'/0'/0/0");
    String privateKey = '0x${bytesToHex(child.privateKey!.toList())}';
    print('私钥: $privateKey');
    EthPrivateKey credentials = EthPrivateKey.fromHex(privateKey);
    EthereumAddress address = credentials.address;
    print('地址: $address');
    Wallet wallet = Wallet.createNew(credentials, password, Random());
    print('keystore: ${wallet.toJson()}');

    final chain =
        ONTOChainModel(chaintype: 'fantom', erctype: 'frc20', chainID: '250')
            .toJson();
    List<String> chains = [chain];
    ONTOWalletModel walletModel = ONTOWalletModel(
        walletName: name,
        evmAddress: address.toString(),
        mnemonic: mnemonic,
        keystore: wallet.toJson(),
        password: password,
        chains: chains);

    currentwallet = walletModel;
    ONTOCache.getInstance()
        .setString('ONTOWalletActiveID', walletModel.activiteID);

    List<String>? exitsWallets =
        ONTOCache.getInstance().getStringList(walletsCache);
    if (exitsWallets == null) {
      List<String> wallets = [walletModel.toJson()];
      ONTOCache.getInstance().setStringList(walletsCache, wallets);
      showToast('添加成功');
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
      }
    }
    notifyListeners();
  }
}

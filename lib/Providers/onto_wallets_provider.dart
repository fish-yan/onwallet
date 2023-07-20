import 'package:flutter/foundation.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache_manager.dart';
import 'package:onto/Providers/onto_wallets_manager.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Asset/onto_asset_net.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:bip39/bip39.dart' as bip39;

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

  ///添加链
  void addChain(
      List<Map<String, dynamic>> chainList, VoidCallback successBlock) {
    for (var element in chainList) {
      if (element["status"] == true) {
        ONTOCacheManager.addEVMChain(element);
      }
    }
    successBlock();
    getListData(currentwallet);
  }

  ///导入钱包
  void importMnemonicWallet(String mnemonic, String name, String password) {
    ONTOWalletModel? walletModel =
        ONTOWalletsaManger().createWallet(mnemonic, name, password);
    if (walletModel != null) {
      showToast('导入成功');
      notifyListeners();
      getCurrentWallet();
    }
  }

  ///创建钱包
  void createWallet(String name, String password) {
    String mnemonic = bip39.generateMnemonic();
    ONTOWalletModel? walletModel =
        ONTOWalletsaManger().createWallet(mnemonic, name, password);
    if (walletModel != null) {
      showToast('创建成功');
      getCurrentWallet();
    }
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

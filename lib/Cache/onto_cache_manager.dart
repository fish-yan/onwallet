import 'package:common_utils/common_utils.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Providers/onto_wallets_manager.dart';
import 'package:onto/Utils/onto_common.dart';

class ONTOCacheManager {
  ///根据助记词或者地址获取当前wallet
  static ONTOWalletModel? getWalletWithMnemonic(
      {String? mnemonic, String? address}) {
    List<String>? exitsWallets =
        ONTOCache.getInstance().getStringList(walletsCache);
    ONTOWalletModel? activeWallet;
    if (!ObjectUtil.isEmptyList(exitsWallets)) {
      for (var element in exitsWallets!) {
        ONTOWalletModel wallet = ONTOWalletModel.fromJson(element);
        if (!ObjectUtil.isEmptyString(mnemonic) &&
            wallet.mnemonic == mnemonic) {
          activeWallet = wallet;
          break;
        }

        if (!ObjectUtil.isEmptyString(address) &&
            wallet.evmAddress == address) {
          activeWallet = wallet;
          break;
        }
      }
    }
    return activeWallet;
  }

  ///存储wallet
  static saveWallet(ONTOWalletModel walletModel) {
    List<String>? exitsWallets =
        ONTOCache.getInstance().getStringList(walletsCache);
    List<String> chains = getDefaultChainList();
    ONTOCache.getInstance().setStringList(walletModel.activiteID, chains);
    ONTOCache.getInstance().setString(activeWalletId, walletModel.activiteID);
    if (exitsWallets == null) {
      List<String> wallets = [walletModel.toJson()];
      ONTOCache.getInstance().setStringList(walletsCache, wallets);
    } else {
      exitsWallets.add(walletModel.toJson());
      ONTOCache.getInstance().setStringList(walletsCache, exitsWallets);
    }
  }

  ///获取当前钱包对应的chain
  static List<ONTOChainModel>? getChainListFromWalletId(String walletId) {
    List<String>? chainList = ONTOCache.getInstance().getStringList(walletId);
    if (ObjectUtil.isEmptyList(chainList)) {
      return null;
    }
    return chainList!.map((e) => ONTOChainModel.fromJson(e)).toList();
  }

  ///检测当前chain是否已经存在
  static bool checkExist(String chainType) {
    List<ONTOChainModel>? chainList =
        getChainListFromWalletId(ONTOWalletsaManger().activeWallet!.activiteID);
    if (ObjectUtil.isEmptyList(chainList)) {
      return false;
    }
    bool exist = false;
    for (var element in chainList!) {
      if (element.chain == chainType) {
        exist = true;
        break;
      }
    }
    return exist;
  }

  ///添加EVMchain
  static addEVMChain(Map<String, dynamic> chain) {
    List<ONTOChainModel>? chainList =
        getChainListFromWalletId(ONTOWalletsaManger().activeWallet!.activiteID);

    if (ObjectUtil.isEmptyList(chainList)) {
      return;
    }

    bool exist = false;
    for (var element in chainList!) {
      if (element.chain == chain["chainType"]) {
        exist = true;
        return;
      }
    }

    if (exist) {
      return;
    }

    final chainString = ONTOChainModel(
            address: "",
            chain: chain["chainType"],
            chainID: chain["chainId"].toString(),
            erc20type: chain["ERCType"])
        .toJson();
    List<String>? chainListString = ONTOCache.getInstance()
        .getStringList(ONTOWalletsaManger().activeWallet!.activiteID);
    chainListString!.add(chainString);
    ONTOCache.getInstance().setStringList(
        ONTOWalletsaManger().activeWallet!.activiteID, chainListString);
  }
}

import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Utils/onto_common.dart';

class ONTOWalletsaManger {
  List<ONTOWalletModel> wallets = [];
  static ONTOWalletsaManger? _instance;
  ONTOWalletsaManger._internal() {
    _instance = this;
  }
  factory ONTOWalletsaManger() => _instance ?? ONTOWalletsaManger._internal();

  ONTOWalletModel? getActiveWallet() {
    ONTOWalletModel? currentwallet;
    String? activeId = ONTOCache.getInstance().getString('ONTOWalletActiveID');
    var walletsAr = ONTOCache.getInstance().getStringList(walletsCache);

    if (walletsAr is List<String>) {
      for (var element in walletsAr) {
        ONTOWalletModel walletV = ONTOWalletModel.fromJson(element);
        if (walletV.activiteID == activeId) {
          currentwallet = walletV;
        }
        wallets.add(walletV);
      }

      if (currentwallet == null && wallets.isNotEmpty) {
        currentwallet = wallets.first;
        print("activeId: $activeId");
      }
      return currentwallet;
    }
    return null;
  }
}

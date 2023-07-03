import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Utils/onto_common.dart';

class ONTOWalletsaManger {
  ONTOWalletModel? currentwallet;
  List<ONTOWalletModel> wallets = [];
  static ONTOWalletsaManger? _instance;
  ONTOWalletsaManger._internal() {
    _instance = this;
    getActiveWallet();
  }
  factory ONTOWalletsaManger() => _instance ?? ONTOWalletsaManger._internal();

  getActiveWallet() {
    String? activeId = ONTOCache.getInstance().getString('ONTOWalletActiveID');
    var walletsAr = ONTOCache.getInstance().getStringList(walletsCache);

    if (walletsAr is List<String>) {
      // var walletsArray = wallets.map((e) {
      //   ONTOWalletModel.fromJson(e);
      // });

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
    }
  }
}

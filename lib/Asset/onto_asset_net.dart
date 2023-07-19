import 'package:common_utils/common_utils.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Net/ONTOHttpClient.dart';
import 'package:onto/Providers/onto_cache_manager.dart';

class ONTOAssetNet {
  static Future<ONTOHomeModel?> getListData(ONTOWalletModel model) async {
    List<ONTOChainModel>? chains =
        ONTOCacheManager.getChainListFromWalletId(model.activiteID);
    if (ObjectUtil.isEmptyList(chains)) {
      return null;
    }

    var addressList = chains!.map((e) {
      if (ObjectUtil.isEmptyString(e.address)) {
        e.address = model.evmAddress;
      }
      e.address = model.evmAddress;
      return {'address': e.address!, 'chain': e.chain!, "cancel_token": []};
    }).toList();

    // List<Map<String, dynamic>> addressList = [
    //   {
    //     "address": "0x3DDa64705BE3b4D9c512B707Ef480795f45070CC",
    //     "chain": "eth",
    //     "cancel_token": []
    //   },
    //   {
    //     "address": "AJf76mHPS3vvd2KgBJp4wp7YDkuYAKDN4J",
    //     "chain": "ont",
    //     "cancel_token": []
    //   },
    //   {
    //     "address": "0x3DDa64705BE3b4D9c512B707Ef480795f45070CC",
    //     "chain": "fantom",
    //     "cancel_token": []
    //   },
    // ];

    Map<String, dynamic> parm = {
      'app_code': '5F5A9E27-8BFE-4D08-9E81-4D3B878E97A9',
      "currency_name": 'USD',
      "ont_id": "did:ont:AJf76mHPS3vvd2KgBJp4wp7YDkuYAKDN4J",
      'wallet_detail': [
        {
          "address_list": addressList,
          "wallet_name": model.walletName,
          "chain": "multichain"
        }
      ]
    };
    Map<String, dynamic>? mapValue = await ONTOHttpClient()
        .request<Map<String, dynamic>>('/S5/api/v1/onto/wallet/multichain',
            method: 'post', data: parm);
    if (mapValue != null) {
      ONTOHomeModel homeModel = ONTOHomeModel.fromMap(mapValue);
      return Future.value(homeModel);
    } else {
      return null;
    }
  }
}

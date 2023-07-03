import 'package:flutter/material.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';
import 'package:onto/Asset/onto_asset_net.dart';
import 'package:onto/Providers/onto_wallets_provider.dart';
import 'package:provider/provider.dart';

class ONTOAssetVC extends StatefulWidget {
  final String name;
  const ONTOAssetVC(this.name, {Key? key}) : super(key: key);

  @override
  State<ONTOAssetVC> createState() => _ONTOAssetVCState();
}

class _ONTOAssetVCState extends State<ONTOAssetVC>
    with AutomaticKeepAliveClientMixin {
  ONTOHomeModel? homeModel;

  ///请求数据
  getListData(ONTOWalletModel? walletmodel) {
    if (walletmodel != null) {
      ONTOAssetNet.getListData(walletmodel).then((value) {
        setState(() {
          homeModel = value;
        });
      });
    }
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    ONTOWalletModel? walletmodel =
        context.watch<ONOTWalletsProvider>().currentwallet;
    getListData(walletmodel);

    if (homeModel == null) {
      return const Center(
        child: Text(
          '请添加钱包',
          style: TextStyle(fontSize: 26),
        ),
      );
    }
    return ListView.builder(
        padding: const EdgeInsets.only(top: 0),
        shrinkWrap: false,
        physics: const ScrollPhysics(),
        itemCount: homeModel?.token_list.length,
        itemExtent: 60,
        itemBuilder: (context, index) {
          Map<String, dynamic>? map = homeModel!.token_list[index];
          ONTOTokenModel tokenModel = ONTOTokenModel.fromMap(map);
          print(tokenModel.icon);
          return ListTile(
            onTap: () {
              Navigator.of(context)
                  .pushNamed(ONTOAssetDetailPage.assetDetailPage);
            },
            leading: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.redAccent,
                      width: 1,
                    )),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        tokenModel.icon,
                        width: 40,
                        height: 40,
                      ),
                    ),
                    const Positioned(
                      bottom: 0,
                      right: 0,
                      child: Icon(
                        Icons.favorite,
                        color: Colors.amber,
                        size: 18,
                      ),
                    )
                  ],
                )),
            title: Text(
              tokenModel.token_name,
            ),
          );
        });
  }
}

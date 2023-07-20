import 'package:flutter/material.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';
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
  // ONTOHomeModel? homeModel;

  @override
  void initState() {
    super.initState();
    print('开始加载');
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    print('开始build');
    if (widget.name == 'NFT') {
      return const Center(
        child: Text('暂无NFT'),
      );
    }

    return Consumer<ONOTWalletsProvider>(
      builder: (context, value, child) {
        ONTOHomeModel? home = value.homeModel;
        if (home == null) {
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
            itemCount: home.token_list.length,
            itemExtent: 60,
            itemBuilder: (context, index) {
              ONTOTokenModel tokenModel = home.token_list[index];
              return _buildListTitle(tokenModel: tokenModel);
            });
      },
    );
  }
}

// ignore: camel_case_types
class _buildListTitle extends StatelessWidget {
  const _buildListTitle({
    required this.tokenModel,
  });

  final ONTOTokenModel tokenModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        Navigator.of(context).pushNamed(ONTOAssetDetailPage.assetDetailPage,
            arguments: tokenModel);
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
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(tokenModel.icon),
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
        tokenModel.token_name.toUpperCase(),
      ),
      subtitle: Text(r"$" + tokenModel.currency_price),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            tokenModel.amount,
          ),
          Text(r"$" + tokenModel.currency)
        ],
      ),
    );
  }
}

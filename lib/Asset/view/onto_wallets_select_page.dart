import 'package:flutter/material.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Account/onto_creat_account_page.dart';
import 'package:onto/Account/onto_import_account_page.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Custom/onto_extension.dart';
import 'package:onto/Providers/onto_wallets_provider.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';

class ONTOSelectWalletPage extends StatefulWidget {
  final List<ONTOWalletModel> wallets;
  const ONTOSelectWalletPage({super.key, required this.wallets});

  @override
  State<ONTOSelectWalletPage> createState() => _ONTOSelectWalletPageState();
}

class _ONTOSelectWalletPageState extends State<ONTOSelectWalletPage> {
  @override
  Widget build(BuildContext context) {
    String? activeId = ONTOCache.getInstance().getString('ONTOWalletActiveID');
    return Container(
        height: 600,
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30))),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 26),
                itemCount: widget.wallets.length,
                itemExtent: 50,
                shrinkWrap: false,
                physics: const ScrollPhysics(),
                itemBuilder: (context, index) {
                  Color iconColor = Colors.grey;
                  ONTOWalletModel model = widget.wallets[index];
                  if (activeId != null && model.activiteID == activeId) {
                    iconColor = Colors.red;
                  }
                  return Consumer<ONOTWalletsProvider>(
                    builder: (context, value, child) {
                      return ListTile(
                        minVerticalPadding: 20,
                        leading: ClipOval(
                          child: Image.asset(
                            'assets/images/avatar.png',
                            height: 40,
                            width: 40,
                          ),
                        ),
                        title: Text(model.walletName),
                        onTap: () {
                          ONTOCache.getInstance().setString(
                              'ONTOWalletActiveID', model.activiteID);
                          value.getCurrentWallet();
                          showToast(model.walletName);
                          Navigator.pop(context);
                        },
                        trailing: Icon(Icons.favorite, color: iconColor),
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(
              width: YHSizeFit.screenWidth - 50,
              height: 48,
              child: ONTOBtn(
                "导入钱包",
                enable: true,
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return const ONTOImportAccountVC();
                      },
                      fullscreenDialog: true));
                },
              ),
            ),
            12.ph,
            SizedBox(
              width: YHSizeFit.screenWidth - 50,
              height: 48,
              child: ONTOBtn(
                "创建钱包",
                enable: true,
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return const ONTOCreatAccount();
                      },
                      fullscreenDialog: true));
                },
              ),
            ),
            YHSizeFit.bottomSafeHeight.ph
          ],
        ));
  }
}

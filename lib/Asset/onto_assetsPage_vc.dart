import 'package:flutter/material.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Asset/onto_asset_net.dart';
import 'package:onto/Providers/onto_wallets_provider.dart';
import 'package:onto/Providers/theme_provider.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';
import '../Account/onto_import_account_page.dart';
import 'onto_assets_vc.dart';

class ONTOAssetPageVC extends StatefulWidget {
  const ONTOAssetPageVC({Key? key}) : super(key: key);

  @override
  State<ONTOAssetPageVC> createState() => _ONTOAssetPageVC();
}

class _ONTOAssetPageVC extends State<ONTOAssetPageVC>
    with TickerProviderStateMixin {
  var tabs = ["Assets", "NFT"];

  @override
  void initState() {
    super.initState();
    // ONTOWalletModel? model =
    //     context.read()<ONOTWalletsProvider>().currentwallet;
    // getListData(model);
  }

  @override
  Widget build(BuildContext context) {
    // if (model != null) {
    //   name = model.walletName;
    //   // getListData(model);
    // }
    return DefaultTabController(
        length: tabs.length,
        child: Scaffold(
          body: Consumer<ONOTWalletsProvider>(
            builder: (context, value, child) {
              return NestedScrollView(
                  headerSliverBuilder: (context, bool) {
                    return [
                      SliverAppBar(
                          expandedHeight: 200.0,
                          floating: true,
                          pinned: true,
                          title: Text(
                              value.currentwallet?.walletName ?? 'Wallet Name'),
                          leading: _leading(context),
                          actions: _actions(context),
                          flexibleSpace: FlexibleSpaceBar(
                              centerTitle: true,
                              background: Container(
                                alignment: Alignment.bottomCenter,
                                child: _balanceWidget(value.homeModel),
                              ))),
                      SliverPersistentHeader(
                        delegate: SliverTabBarDelegate(
                          TabBar(
                            tabs: tabs.map((f) => Tab(text: f)).toList(),
                            indicatorColor: Colors.red,
                            indicatorSize: TabBarIndicatorSize.label,
                            unselectedLabelColor: Colors.black,
                            labelColor: Colors.red,
                            labelPadding:
                                const EdgeInsets.only(left: 30, right: 30),
                          ),
                        ),
                        pinned: true,
                      ),
                    ];
                  },
                  body: TabBarView(
                    children: tabs.map((e) => ONTOAssetVC(e)).toList(),
                  ));
            },
          ),
        ));
  }

  Container _balanceWidget(ONTOHomeModel? homeModel) {
    Map<String, dynamic>? balance = homeModel?.all_balance;
    return Container(
      decoration: BoxDecoration(
          color: const Color.fromRGBO(248, 248, 248, 1),
          borderRadius: BorderRadius.circular(10)),
      height: 130,
      alignment: Alignment.bottomCenter,
      width: YHSizeFit.screenWidth - 30,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 12),
            child: Text(
              'Total Assets',
              style:
                  TextStyle(color: Color.fromRGBO(0, 0, 0, 0.3), fontSize: 14),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              textBaseline: TextBaseline.ideographic,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              children: [
                Text(
                  balance?['currency'] ?? '0',
                  style: const TextStyle(
                      color: Colors.black,
                      fontFamily: "Poppins-SemiBold",
                      fontSize: 26),
                ),
                const SizedBox(
                  width: 6,
                ),
                const Text(
                  'USD',
                  style: TextStyle(color: Colors.black, fontSize: 14),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  ///左边头像
  SizedBox _leading(BuildContext context) {
    return SizedBox(
      child: Center(
        child: GestureDetector(
          onTap: () {
            print('点击头像');
            // Navigator.of(context).pushNamed("ontoimportAccount");
            // Navigator.pushNamed(context, "ontoimportAccount");
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) {
                  return const ONTOImportAccountVC();
                },
                fullscreenDialog: true));
          },
          child: const CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage("assets/images/avatar.png"),
          ),
        ),
      ),
    );
  }

  List<Widget> _actions(BuildContext context) {
    bool isDark = context.watch<ThemeProvider>().isDarkModel();
    Color iconColor = isDark ? Colors.red : Colors.black;
    return [
      GestureDetector(
        onTap: () {
          print('模式切换');
          context.read<ThemeProvider>().setTheme(ThemeMode.light);
        },
        child: Icon(
          Icons.scanner_sharp,
          color: iconColor,
        ),
      ),
      const SizedBox(
        width: 14,
      ),
      GestureDetector(
        onTap: () {
          print('模式切换');
          context.read<ThemeProvider>().setTheme(ThemeMode.dark);
        },
        child: GestureDetector(
          child: Icon(
            Icons.favorite,
            color: iconColor,
          ),
        ),
      ),
      const SizedBox(
        width: 16,
      ),
    ];
  }
}

class SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar widget;

  const SliverTabBarDelegate(
    this.widget,
  );

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: widget,
    );
  }

  @override
  bool shouldRebuild(SliverTabBarDelegate oldDelegate) {
    return false;
  }

  @override
  double get maxExtent => widget.preferredSize.height;

  @override
  double get minExtent => widget.preferredSize.height;
}

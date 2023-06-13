import 'package:flutter/material.dart';
import 'package:onto/Asset/view/onto_assets_topView.dart';
import 'package:onto/Asset/view/navigation_bar.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'onto_assets_vc.dart';

class ONTOAssetPageVC extends StatefulWidget {
  const ONTOAssetPageVC({Key? key}) : super(key: key);

  @override
  State<ONTOAssetPageVC> createState() => _ONTOAssetPageVC();
}

class _ONTOAssetPageVC extends State<ONTOAssetPageVC>
    with TickerProviderStateMixin {
  TabController? _controller;
  var tabs = ["Assets", "NFT"];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = TabController(length: tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ONTOAssetsTopView(),
          Container(
            height: 40,
            color: Colors.white,
            child: _tabBar(),
          ),
          Flexible(
              child: TabBarView(
            controller: _controller,
            children: tabs.map((e) => ONTOAssetVC(e)).toList(),
          ))
        ],
      ),
    );
  }

  _tabBar() {
    return TabBar(
      onTap: (index) {},
      indicatorColor: Colors.redAccent,
      indicatorSize: TabBarIndicatorSize.label,
      controller: _controller,
      isScrollable: true,
      tabs: tabs.map<Tab>((e) {
        return Tab(
            child: Text(
          e,
          style: const TextStyle(fontSize: 18, color: Colors.black87),
        ));
      }).toList(),
    );
  }
}

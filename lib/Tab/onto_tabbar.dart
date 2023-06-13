import 'package:flutter/material.dart';
import 'package:onto/Asset/onto_assetsPage_vc.dart';
import 'package:onto/Dapp/onto_dapp_list_page.dart';
import 'package:onto/Market/onto_market_vc.dart';

List<Widget> pages = [
  const ONTOAssetPageVC(),
  const ONTOMarketVC(),
  const ONTODappListPage(),
];

class ONTOTaBar extends StatefulWidget {
  const ONTOTaBar({Key? key}) : super(key: key);

  @override
  State<ONTOTaBar> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ONTOTaBar> {
  int currentIndex = 0;
  static int index = 0;
  final pageController = PageController(initialPage: index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        children: pages,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          _bottomItem("Assets", Icons.home, 0),
          _bottomItem("Market", Icons.favorite, 1),
          _bottomItem("Dapp", Icons.face, 2)
        ],
        backgroundColor: Colors.white,
        selectedItemColor: Colors.red,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          pageController.jumpToPage(index);
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }

  _bottomItem(String title, IconData icon, int index) {
    return BottomNavigationBarItem(
        icon: Icon(icon, color: Colors.grey),
        activeIcon: Icon(icon, color: Colors.redAccent),
        label: title);
  }
}

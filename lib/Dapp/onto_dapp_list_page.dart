import 'package:flutter/material.dart';
import 'package:onto/Dapp/onto_dapp_list_item.dart';
import 'package:onto/Dapp/onto_dapp_list_section_view.dart';

class ONTODappListPage extends StatefulWidget {
  const ONTODappListPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return ONTODappListState();
  }
}

class ONTODappListState extends State<ONTODappListPage> {
  final pageController = PageController();
  final searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DAPP"),
        actions: [
          Container(
            width: 120,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xfff8f8f8),
            ),
            child: TextField(
              controller: searchController,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search, size: 30),
                  border: InputBorder.none, 
                  hintText: "Search",
                  isDense: true,
                  contentPadding: EdgeInsets.all(6)
                ),
            ),
          ),
        ],
        centerTitle: false,
      ),
      body: SafeArea(
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              color: Colors.white,
              height: 156 / 335 * (MediaQuery.sizeOf(context).width - 40) + 20,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: PageView(
                  controller: pageController,
                  children: [
                    Image.asset(
                      "assets/images/dapp_list_banner1.png",
                      fit: BoxFit.fitWidth,
                    ),
                    Image.asset(
                      "assets/images/dapp_list_banner1.png",
                      fit: BoxFit.fitWidth,
                    ),
                  ],
                ),
              ),
            ),
            ONTODappListSectionView(title: "Recently used", onPressedAll: () => {

            }),
            const SizedBox(height: 10),
            ONTODappListSectionView(title: "Recommended", onPressedAll: () => {

            }),
            const SizedBox(height: 10),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: ListView.separated(
                itemCount: 20,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => const Divider(height: 1,),
                itemBuilder: (context, index) {
                  return ONTODappListItem();
                },
                
              ),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ONTODappListPage extends StatefulWidget {
  const ONTODappListPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return ONTODappListState();
  }
}

class ONTODappListState extends State<ONTODappListPage> {
  final pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "DAPP",
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(10),
                width: MediaQuery.sizeOf(context).width - 20,
                height: 156 / 335 * (MediaQuery.sizeOf(context).width - 20),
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
            ],
          ),
        ),
      ),
    );
  }
}

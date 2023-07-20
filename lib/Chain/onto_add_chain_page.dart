import 'package:flutter/material.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Cache/onto_cache_manager.dart';
import 'package:onto/Providers/onto_wallets_manager.dart';
import 'package:onto/Providers/onto_wallets_provider.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:onto/Utils/onto_loading.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';

class ONTOAddChainPage extends StatefulWidget {
  static const addChainRoute = "addChainRoute";
  const ONTOAddChainPage({super.key});

  @override
  State<ONTOAddChainPage> createState() => _ONTOAddChainPageState();
}

class _ONTOAddChainPageState extends State<ONTOAddChainPage> {
  bool isFavator = false;
  List<Map<String, dynamic>> chainList = [];

  @override
  void initState() {
    super.initState();

    // ONTOGetChainListNet.getChainList();
    final value = ONTOWalletsaManger().localChains;
    for (var element in value) {
      Map<String, dynamic> data = Map.from(element);
      data["status"] = ONTOCacheManager.checkExist(data["chainType"]);
      data["addordelete"] = false;
      chainList.add(data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Chain'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: chainList.length,
              itemExtent: 60,
              shrinkWrap: false,
              physics: const ScrollPhysics(),
              itemBuilder: (context, index) {
                Map<String, dynamic> map = chainList[index];
                return CheckboxListTile(
                  value: map["status"],
                  onChanged: (value) {
                    setState(() {
                      map["status"] = !map["status"];
                    });
                  },
                  title: Text(map["name"]),
                  checkColor: Colors.yellow,
                  activeColor: Colors.amber,
                  secondary: ClipOval(
                    child: Image.asset(
                      authIcon,
                      width: 40,
                      height: 40,
                    ),
                  ),
                );
              },
            ),
          ),
          _bottomNex(context)
        ],
      ),
    );
  }

  SizedBox _bottomNex(BuildContext context) {
    return SizedBox(
      height: 150,
      width: YHSizeFit.screenWidth,
      child: Center(
          child: SizedBox(
        width: YHSizeFit.screenWidth - 40,
        height: 48,
        child: Consumer<ONOTWalletsProvider>(
          builder: (context, value, child) {
            return ONTOBtn(
              'Add Chains',
              enable: true,
              onPressed: () {
                ONTOShowLoading().show();
                value.addChain(chainList, () {
                  ONTOShowLoading().removeLoaing();
                  Navigator.of(context).pop();
                });
              },
            );
          },
        ),
      )),
    );
  }
}

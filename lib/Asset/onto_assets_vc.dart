import 'package:flutter/material.dart';
import 'package:onto/Asset/onto_asset_detail_page.dart';

class ONTOAssetVC extends StatefulWidget {
  final String name;
  const ONTOAssetVC(this.name, {Key? key}) : super(key: key);

  @override
  State<ONTOAssetVC> createState() => _ONTOAssetVCState();
}

class _ONTOAssetVCState extends State<ONTOAssetVC>
    with AutomaticKeepAliveClientMixin {
  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        padding: const EdgeInsets.only(top: 0),
        shrinkWrap: false,
        physics: const ScrollPhysics(),
        itemCount: 30,
        itemExtent: 60,
        itemBuilder: (context, index) {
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
                      child: Image.asset(
                        "assets/images/avatar.png",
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
              widget.name,
            ),
          );
        });
  }
}

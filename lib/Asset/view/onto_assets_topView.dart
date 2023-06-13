import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:onto/Account/onto_importAccountVC.dart';

class ONTOAssetsTopView extends StatelessWidget {
  const ONTOAssetsTopView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      padding:
          EdgeInsets.only(left: 12, right: 12, top: YHSizeFit.statusHeight),
      height: 44 + YHSizeFit.statusHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              print('点击头像');

              // Navigator.of(context).pushNamed("ontoimportAccount");
              // Navigator.pushNamed(context, "ontoimportAccount");
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) {
                    return ONTOImportAccountVC();
                  },
                  fullscreenDialog: true));
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "assets/images/avatar.png",
                height: 40,
                width: 40,
              ),
            ),
          ),
          Row(
            children: [
              const Icon(Icons.scanner_sharp),
              const SizedBox(
                width: 10,
              ),
              const Icon(Icons.favorite),
            ],
          )
        ],
      ),
    );
  }
}

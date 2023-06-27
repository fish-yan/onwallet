import 'package:flutter/material.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Utils/onto_color.dart';
import 'package:onto/Utils/yh_sizeFit.dart';

class ONTOAssetDetailPage extends StatelessWidget {
  static const assetDetailPage = "assetDetailPage";
  const ONTOAssetDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('ONT'),
        ),
        body: ConstrainedBox(
          constraints: const BoxConstraints.expand(),

          ///Column的最大宽度为子空间最大的宽度
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 240,
                width: YHSizeFit.screenWidth - 32,
                child: Stack(alignment: Alignment.bottomCenter, children: [
                  Positioned(
                    child: Container(
                      padding: const EdgeInsets.only(top: 40),
                      height: 180,
                      width: YHSizeFit.screenWidth - 32,
                      decoration: BoxDecoration(
                          color: ONTOColor.f8f8f8,
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            '0.0045',
                            style: TextStyle(
                              fontSize: 22,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _sendBtn('发送', () {
                                print('发送');
                              }),
                              const SizedBox(
                                width: 20,
                              ),
                              _sendBtn('接收', () {
                                print('接收');
                              }),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 12,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage("assets/images/avatar.png"),
                    ),
                  ),
                ]),
              )
            ],
          ),
        ));
  }

  SizedBox _sendBtn(String text, VoidCallback tapAction) {
    return SizedBox(
        height: 50,
        width: 100,
        child: ONTOBtn(
          text,
          enable: true,
          onPressed: tapAction,
        ));
  }
}

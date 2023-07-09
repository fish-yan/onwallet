import 'package:flutter/material.dart';
import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Asset/onto_token_send_page.dart';
import 'package:onto/Asset/view/onto_receive_page.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Utils/onto_color.dart';
import 'package:onto/Utils/yh_sizeFit.dart';

class ONTOAssetDetailPage extends StatelessWidget {
  static const assetDetailPage = "assetDetailPage";
  const ONTOAssetDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ONTOTokenModel tokenModel =
        ModalRoute.of(context)?.settings.arguments as ONTOTokenModel;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            tokenModel.token_name.toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 22),
          ),
        ),
        body: Builder(builder: (context) {
          return ConstrainedBox(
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
                            Text(
                              tokenModel.amount,
                              style: const TextStyle(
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
                                  // Navigator.of(context).pushNamed(
                                  //     ONTOTokenSendPage.tokensendPage,
                                  //     arguments: tokenModel);

                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) {
                                      return ONTOTokenSendPage(
                                          tokenModel: tokenModel);
                                    },
                                  ));
                                }),
                                const SizedBox(
                                  width: 20,
                                ),
                                _sendBtn('接收', () {
                                  _showReceiveSheet(context, tokenModel);
                                }),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      child: CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(tokenModel.icon),
                      ),
                    ),
                  ]),
                )
              ],
            ),
          );
        }));
  }

  Future<dynamic> _showReceiveSheet(
      BuildContext context, ONTOTokenModel tokenModel) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ONTOReceivePage(
          token: tokenModel,
        );
      },
    );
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

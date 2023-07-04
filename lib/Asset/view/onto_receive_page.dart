// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Utils/onto_common.dart';

class ONTOReceivePage extends StatelessWidget {
  final ONTOTokenModel token;
  const ONTOReceivePage({
    Key? key,
    required this.token,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30))),
      height: 600,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 30, left: 30, right: 16, bottom: 20),
            child: Text(
              '扫描二维码, 向我付款',
              style: TextStyle(fontSize: 18),
            ),
          ),
          QrImageView(
            data: token.address,
            version: QrVersions.auto,
            size: 240,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30, left: 30, right: 16),
            child: Text(
              token.address,
              style: const TextStyle(fontSize: 18),
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _sendBtn('复制', () {
                Clipboard.setData(ClipboardData(text: token.address));
                showToast('复制成功');
              }),
              const SizedBox(
                width: 30,
              ),
              _sendBtn('分享', () {}),
            ],
          )
        ],
      ),
    );
  }

  SizedBox _sendBtn(String text, VoidCallback tapAction) {
    return SizedBox(
        height: 40,
        width: 100,
        child: ONTOBtn(
          text,
          enable: true,
          onPressed: tapAction,
        ));
  }
}

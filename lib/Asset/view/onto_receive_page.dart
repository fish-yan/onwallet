import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ONTOReceivePage extends StatelessWidget {
  const ONTOReceivePage({
    super.key,
  });

  final address = '0x67CCaFF28eC1e9d38eC18BA82835b27dB3f215cA';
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
            data: address,
            version: QrVersions.auto,
            size: 240,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30, left: 30, right: 16),
            child: Text(
              address,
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
                Clipboard.setData(ClipboardData(text: address));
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

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:common_utils/common_utils.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:onto/Asset/model/onto_home_model.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Custom/onto_extension.dart';
import 'package:onto/Net/onto_fee_net.dart';
import 'package:onto/Providers/onto_evm_tools.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:onto/Utils/onto_loading.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:onto/main.dart';

// ignore: must_be_immutable
class ONTOTokenSendPage extends StatefulWidget {
  static const String tokensendPage = 'ONTOTokenSendPage';
  ONTOTokenModel tokenModel;
  ONTOTokenSendPage({
    Key? key,
    required this.tokenModel,
  }) : super(key: key);

  @override
  State<ONTOTokenSendPage> createState() => _ONTOTokenSendPageState();
}

class _ONTOTokenSendPageState extends State<ONTOTokenSendPage> {
  String address = '';
  String amount = '';
  String gas = '';
  String currency = '';
  late FToast fToast;

  @override
  void initState() {
    super.initState();
    fToast = FToast();
    fToast.init(navigatorKey.currentContext!);
    ONTOFeeClient.getFeeWithChainType(chainType: widget.tokenModel.token_type)
        .then((value) {
      final fee = value.average;

      final feeValue =
          NumUtil.multiplyDecStr(fee!, widget.tokenModel.gas_limit);

      final feeString = NumUtil.divideDecStr(
          feeValue.toString(), BigInt.from(10).pow(10).toString());
      final currencyValue = NumUtil.multiplyDecStr(
          feeString.toString(), widget.tokenModel.currency_price);
      setState(() {
        gas = NumUtil.getNumByValueStr(feeString.toString(), fractionDigits: 6)
            .toString();
        currency = currencyValue.toString();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // final ONTOTokenModel tokenModel = getArguments<ONTOTokenModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send'),
      ),
      body: gas.isEmpty ? platformIndicator() : _sizeContain(),
    );
  }

  SizedBox _sizeContain() {
    return SizedBox.expand(
      child: Column(
        children: [
          Expanded(
              child: ListView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 12),
            children: [
              Text(
                'Send ${widget.tokenModel.token_name.toUpperCase()}',
                style: const TextStyle(
                    fontSize: 26, fontFamily: 'Poppins-SemiBold'),
              ),
              _receiveAddress('收款地址', 'address', (value) {
                address = value;
              }),
              _receiveAddress('转账数量', 'amount', (value) {
                amount = value;
              }),
              _gasWidget(widget.tokenModel)
            ],
          )),
          SizedBox(
            width: YHSizeFit.screenWidth - 50,
            height: 48,
            child: ONTOBtn(
              "确认",
              enable: true,
              onPressed: () {
                _ensureTranscation(widget.tokenModel);
              },
            ),
          ),
          YHSizeFit.bottomSafeHeight.ph
        ],
      ),
    );
  }

  Widget _receiveAddress(
      String text, String hintText, ValueChanged<String>? onChanged) {
    return Container(
      height: 120,
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 16),
          ),
          12.ph,
          TextField(
            maxLines: 1,
            onChanged: onChanged,
            decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hintText: hintText,
                border: const OutlineInputBorder(borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                ),
                labelText: "",
                labelStyle:
                    const TextStyle(color: Color.fromRGBO(0, 0, 0, 0.3)),
                enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                    borderSide: BorderSide(
                        color: Color.fromRGBO(0, 0, 0, 0.3), width: 1)),
                focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                    borderSide: BorderSide(
                        color: Color.fromRGBO(0, 0, 0, 0.3), width: 1))),
          ),
        ],
      ),
    );
  }

  Widget _gasWidget(ONTOTokenModel tokenModel) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '矿工费',
            style: TextStyle(fontSize: 16),
          ),
          12.ph,
          Container(
            height: 70,
            width: YHSizeFit.screenWidth - 32,
            padding: const EdgeInsets.only(left: 6, top: 8),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(6)),
              border: Border.all(
                  width: 1, color: const Color.fromRGBO(0, 0, 0, 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$gas ${tokenModel.token_name.toUpperCase()}',
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  '$currency USD',
                  style: const TextStyle(
                      fontSize: 16, color: Color.fromRGBO(0, 0, 0, 0.3)),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  _ensureTranscation(ONTOTokenModel tokenModel) {
    fToast.showToast(
      child: const ONTOLoding(),
      toastDuration: const Duration(minutes: 10),
      gravity: ToastGravity.CENTER,
      positionedToastBuilder: (context, child) {
        return Positioned(
          child: child,
        );
      },
    );

    // Future.delayed(const Duration(seconds: 10), () {
    //   fToast.removeCustomToast();
    // });

    ONTOEVMTools.sendCoin(
            chain: tokenModel.token_type,
            value: amount,
            fromAddress: '',
            toAddress: address)
        .then((value) {
      if (value.isNotEmpty) {
        fToast.removeCustomToast();
      }
    });
  }
}

import 'package:flutter/material.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Providers/onto_wallets_provider.dart';
import 'package:onto/Utils/onto_color.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';

class ONTOCreatAccount extends StatefulWidget {
  const ONTOCreatAccount({super.key});

  @override
  State<ONTOCreatAccount> createState() => _ONTOCreatAccountState();
}

class _ONTOCreatAccountState extends State<ONTOCreatAccount> {
  String name = '';
  String password = '';
  bool isNextEnable = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Creat Account"),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [_tipText(), _centerInfo(context), _bottomNex(context)],
      ),
    );
  }

  Widget _tipText() {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
      child: const Text(
        "Creat ONT ID digital identity Wallet UI Success",
        style: TextStyle(fontSize: 20, fontFamily: 'Poppins-SemiBold'),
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
        child: ONTOBtn(
          'Creat Wallet',
          enable: isNextEnable,
          onPressed: () {
            context.read<ONOTWalletsProvider>().createWallet(name, password);
            print('创建钱包');
            Navigator.of(context).pop();
          },
        ),
      )),
    );
  }

  Expanded _centerInfo(BuildContext context) {
    return Expanded(
        child: Container(
            decoration: BoxDecoration(
                color: ONTOColor.f8f8f8,
                borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(20), right: Radius.circular(20))),
            child: ListView(
              children: [_nameWidget(), _passwordWidget()],
            )));
  }

  Widget _nameWidget() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
      child: TextField(
        maxLines: 1,
        onChanged: (value) {
          name = value;

          checkNextStatus();
        },
        decoration: const InputDecoration(
            fillColor: Colors.white,
            filled: true,
            helperText:
                "Charactes,puncation marks,symbols and numbers are support",
            helperMaxLines: 2,
            hintText: 'Please Enter name',
            border: InputBorder.none,
            contentPadding: EdgeInsets.only(left: 6, right: 6),
            labelText: "Wallet Name",
            labelStyle: TextStyle(color: Color.fromRGBO(0, 0, 0, 0.3)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                borderSide:
                    BorderSide(color: Color.fromRGBO(0, 0, 0, 0.3), width: 1)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                borderSide:
                    BorderSide(color: Color.fromRGBO(0, 0, 0, 0.3), width: 1))),
      ),
    );
  }

  Widget _passwordWidget() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
      child: TextField(
        maxLines: 1,
        onChanged: (value) {
          password = value;
          checkNextStatus();
        },
        decoration: const InputDecoration(
            fillColor: Colors.white,
            filled: true,
            helperText:
                "The password is used to sign contracts and confirm transactions on this device. It cannot be used to restore your account. ONTO will not store your password and cannot retrieve it. Please remember your password.",
            helperMaxLines: 6,
            hintText: 'Set password',
            border: InputBorder.none,
            contentPadding: EdgeInsets.only(left: 6, right: 6),
            labelText: "Password",
            labelStyle: TextStyle(color: Color.fromRGBO(0, 0, 0, 0.3)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                borderSide:
                    BorderSide(color: Color.fromRGBO(0, 0, 0, 0.3), width: 1)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                borderSide:
                    BorderSide(color: Color.fromRGBO(0, 0, 0, 0.3), width: 1))),
      ),
    );
  }

  checkNextStatus() {
    setState(() {
      if (name.isNotEmpty && password.isNotEmpty) {
        isNextEnable = true;
      } else {
        isNextEnable = false;
      }
    });
  }
}

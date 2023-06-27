import 'package:flutter/material.dart';
import 'package:onto/Account/onto_account_provider.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';

class ONTOImportAccountVC extends StatefulWidget {
  static const accountRoute = "ontoimportAccount";
  const ONTOImportAccountVC({Key? key}) : super(key: key);

  @override
  State<ONTOImportAccountVC> createState() => _ONTOImportAccountVCState();
}

class _ONTOImportAccountVCState extends State<ONTOImportAccountVC> {
  String mnemoic = '';
  String name = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Import Account"),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ChangeNotifierProvider(
        create: (context) => ONTOAccountProvider(),
        child: Column(
          children: [
            _tipText(),
            _centerInfo(context),
            _bottomNex(context),
          ],
        ),
      ),
    );
  }

  Widget _tipText() {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
      child: const Text(
        "Import ONT ID digital identity Wallet UI Success",
        style: TextStyle(
            fontSize: 20, color: Colors.black, fontFamily: 'Poppins-SemiBold'),
      ),
    );
  }

  Container _bottomNex(BuildContext context) {
    return Container(
      height: 150,
      width: YHSizeFit.screenWidth,
      color: Colors.white,
      child: Center(
        child: Consumer<ONTOAccountProvider>(
          builder: (context, value, child) {
            return TextButton(
              onPressed: value.nextAction,
              style: ButtonStyle(
                fixedSize: MaterialStateProperty.all(const Size(300, 48)),
                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                  (Set<MaterialState> states) {
                    if (states.contains(MaterialState.pressed)) {
                      return Colors.black.withOpacity(0.5);
                    }
                    return value.enableNext
                        ? Colors.black
                        : Colors.black.withOpacity(0.3);
                  },
                ),
              ),
              child: Text(
                value.btnText,
                style: const TextStyle(color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }

  Expanded _centerInfo(BuildContext context) {
    return Expanded(
        child: Container(
      decoration: const BoxDecoration(
          color: Color.fromARGB(1, 248, 248, 248),
          borderRadius: BorderRadius.horizontal(
              left: Radius.circular(20), right: Radius.circular(20))),
      child: Consumer<ONTOAccountProvider>(
        builder: (context, value, child) {
          return ListView(
            children: [
              _mnemonic(value),
              _nameWidget(value),
              _passwordWidget(value)
            ],
          );
        },
      ),
    ));
  }

  Widget _mnemonic(ONTOAccountProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 12),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            border:
                Border.all(width: 1, color: const Color.fromRGBO(0, 0, 0, 0.3)),
            borderRadius: BorderRadius.circular(6)),
        child: TextField(
          maxLines: 6,
          controller: provider.mnemonicVC,
          onChanged: (value) {
            provider.changeStaus();
          },
          decoration: const InputDecoration(
              hintText: 'Please Enter mnemonic',
              border: InputBorder.none,
              contentPadding: EdgeInsets.only(left: 6, right: 6, top: 6)),
        ),
      ),
    );
  }

  Widget _nameWidget(ONTOAccountProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
      child: TextField(
        maxLines: 1,
        controller: provider.userNameVC,
        onChanged: (value) {
          provider.changeStaus();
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

  Widget _passwordWidget(ONTOAccountProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
      child: TextField(
        maxLines: 1,
        controller: provider.passwordVC,
        onChanged: (value) {
          provider.changeStaus();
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

  nextAction() {
    print('我的($name) -- ($mnemoic) --($password)');
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:onto/Utils/yh_sizeFit.dart';

class ONTOImportAccountVC extends StatelessWidget {
  static const accountRoute = "ontoimportAccount";
  const ONTOImportAccountVC({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Import Account"),
      ),
      body: Column(
        children: [_tipText(), _centerInfo(), _bottomNex()],
      ),
    );
  }

  Widget _tipText() {
    return Container(
      color: Colors.white,
      child: Text(
        "Import ONT ID digital identity Wallet UI Success",
        style: TextStyle(
            fontSize: 20, color: Colors.black, fontFamily: 'Poppins-SemiBold'),
      ),
    );
  }

  Container _bottomNex() {
    return Container(
      height: 150,
      width: YHSizeFit.screenWidth,
      color: Colors.white,
      child: Center(
        child: TextButton(
          onPressed: () {},
          child: Text("Next"),
          style: ButtonStyle(
            fixedSize: MaterialStateProperty.all(Size(300, 48)),
            backgroundColor: MaterialStateProperty.resolveWith<Color>(
              (Set<MaterialState> states) {
                if (states.contains(MaterialState.pressed)) {
                  return Colors.black.withOpacity(0.5);
                }
                return Colors.black;
              },
            ),
          ),
        ),
      ),
    );
  }

  Expanded _centerInfo() {
    return Expanded(
        child: Container(
      color: Color.fromARGB(1, 248, 248, 248),
      child: ListView(
        children: [_mnemonic(), _nameWidget()],
      ),
    ));
  }

  Widget _mnemonic() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 12),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1, color: Color.fromRGBO(0, 0, 0, 0.3)),
            borderRadius: BorderRadius.circular(6)),
        child: const TextField(
          maxLines: 6,
          decoration: InputDecoration(
              hintText: 'Please Enter mnemonic',
              border: InputBorder.none,
              contentPadding: EdgeInsets.only(left: 6, right: 6, top: 6)),
        ),
      ),
    );
  }

  Widget _nameWidget() {
    return const Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 12),
      child: const TextField(
        maxLines: 1,
        decoration: InputDecoration(
            fillColor: Colors.white,
            helperText:
                "Charactes,puncation marks,symbols and numbers are support",
            hintText: 'Please Enter name',
            border: InputBorder.none,
            contentPadding: EdgeInsets.only(left: 6, right: 6),
            labelText: "Wallet Name",
            labelStyle: TextStyle(color: Colors.amberAccent),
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
}

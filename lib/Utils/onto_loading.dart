import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:onto/Custom/onto_extension.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:onto/main.dart';

class ONTOLoding extends StatelessWidget {
  const ONTOLoding({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints.expand(), // 自适应屏幕
      // color: const Color.fromRGBO(0, 0, 0, 0.2),
      child: Container(
        color: Colors.black.withOpacity(0.3),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [platformIndicator(), 20.ph, const Text('Loading')],
        ),
      ),
    );
  }
}

///展示自定义loading
class ONTOShowLoading {
  final fToast = FToast().init(navigatorKey.currentContext!);
  show() {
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
  }

  removeLoaing() {
    fToast.removeCustomToast();
  }
}

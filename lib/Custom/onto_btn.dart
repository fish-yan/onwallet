import 'package:flutter/material.dart';

class ONTOBtn extends StatelessWidget {
  final String title;
  final bool enable;
  final VoidCallback? onPressed;
  const ONTOBtn(this.title, {Key? key, this.enable = false, this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      disabledColor: Colors.grey,
      color: Colors.blue,
      height: 45,
      //这个点击方法控制着是不是disable
      onPressed: enable ? onPressed : null,
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, color: Colors.white),
      ),
    );
  }
}

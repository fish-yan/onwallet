import 'package:flutter/material.dart';
import '../../Utils/yh_sizeFit.dart';

class BiliNavigationBar extends StatelessWidget {
  final double height;
  final Color color;
  final Widget child;
  const BiliNavigationBar(
    this.child, {
    Key? key,
    this.height = 46,
    this.color = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: YHSizeFit.statusHeight),
      child: child,
      height: YHSizeFit.navbarHeight,
      decoration: BoxDecoration(color: color),
    );
  }
}

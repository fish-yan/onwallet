import 'package:flutter/material.dart';

class ONTODappListSectionTitle extends StatefulWidget {
  const ONTODappListSectionTitle({super.key, required this.titles, required this.onChange});
  final String titles;
  final void Function(int) onChange;

  @override
  State<ONTODappListSectionTitle> createState() => _ONTODappListSectionTitleState();
}

class _ONTODappListSectionTitleState extends State<ONTODappListSectionTitle> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
import 'package:flutter/material.dart';

class ONTODappListSectionView extends StatefulWidget {
  const ONTODappListSectionView(
      {super.key, required this.title, required this.onPressedAll});

  final String title;
  final VoidCallback? onPressedAll;

  @override
  State<ONTODappListSectionView> createState() =>
      _ONTODappListSectionViewState();
}

class _ONTODappListSectionViewState extends State<ONTODappListSectionView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
      child: Column(
        children: [
          _renderSectionHeader(),
          const SizedBox(height: 20),
          SizedBox(
            height: 98,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              separatorBuilder: (context, index) => const SizedBox(width: 20),
              itemBuilder: (context, index) {
                return _renderSectionItem("dapp_list_section_item", "BabyWay");
              },
            ),
          )
        ],
      ),
    );
  }

  _renderSectionHeader() {
    return SizedBox(
      height: 23,
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(
            width: 51,
            child: MaterialButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11.5),
                  side: const BorderSide(color: Color(0xfff0f0f0))),
              padding: const EdgeInsets.only(left: 8, right: 0),
              onPressed: widget.onPressedAll,
              child: const Row(
                children: [
                  Text(
                    "All",
                    style: TextStyle(fontSize: 14, color: Color(0xff808080)),
                  ),
                  Icon(
                    Icons.navigate_next,
                    color: Color(0xff808080),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _renderSectionItem(String img, String label) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: Image.asset("assets/images/$img.png", width: 60, height: 60,),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        )
      ],
    );
  }
}

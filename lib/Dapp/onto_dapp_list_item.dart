import 'package:flutter/material.dart';

class ONTODappListItem extends StatelessWidget {
  const ONTODappListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      child: Row(
        children: [
          Image.asset(
            "assets/images/dapp_list_item.png",
            height: 60,
            width: 60,
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "CoinMarketCap",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: const Color(0x1a7AA641),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text("Hot", style: TextStyle(
                      color: Color(0xff7AA641),
                      fontSize: 10,
                      fontWeight: FontWeight.w500
                    ),)
                  )
                ],
              ),
              const Text("Farming  & Staking AMM on BSC ", style: TextStyle(
                color: Color(0x99000000),
                fontSize: 12
              ),),
              Row(
                children: [
                  Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0x1aB3B3B3)
                    ),
                    child: const Icon(Icons.home, color: Color(0xffB3B3B3), size: 15,),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0x1aB3B3B3)
                    ),
                    child: const Icon(Icons.favorite, color: Color(0xffB3B3B3), size: 15,),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0x1aB3B3B3)
                    ),
                    child: const Icon(Icons.star, color: Color(0xffB3B3B3), size: 15,),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}

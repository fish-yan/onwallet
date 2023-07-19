import 'package:onto/Net/ONTOHttpClient.dart';

class ONTOGetChainListNet {
  static getChainList() async {
    var mapValue = await ONTOHttpClient()
        .request("/S5/v2/ontoservice/chain_tab", method: 'get');
    print(mapValue);
  }
}

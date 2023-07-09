import 'package:flutter/services.dart';
import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Providers/onto_wallets_manager.dart';
import 'package:web3dart/web3dart.dart';
import 'package:http/http.dart';

class ONTOEVMTools {
  ///转账功能
  static Future<String> sendCoin(
      {required String chain,
      int? chainId,
      required String value,
      String? contractAddress,
      required String fromAddress,
      required String toAddress,
      String? gasPrice,
      String? gas}) async {
    List<Map<String, dynamic>> chains = ONTOWalletsaManger().localChains;
    ONTOWalletModel? wallet = ONTOWalletsaManger().activeWallet;
    Map<String, dynamic>? token;
    for (var element in chains) {
      if (element['chainType'] == chain) {
        token = element;
      }
    }
    if (token == null || wallet == null) {
      return Future.value('fail');
    }
    chainId ??= token["chainId"];

    ///验证地址
    if (fromAddress.isEmpty) {
      fromAddress = wallet.evmAddress;
    }
    Web3Client client = Web3Client(token['rpcUrl'], Client());
    EthPrivateKey credentials = EthPrivateKey.fromHex(wallet.privateKey);

    ///gasprice
    EtherAmount gasPriceV;
    if (gasPrice == null) {
      gasPriceV = await client.getGasPrice();
    } else {
      gasPriceV = EtherAmount.fromBase10String(EtherUnit.ether, gasPrice);
    }

    EthereumAddress to = EthereumAddress.fromHex(toAddress);
    EthereumAddress from = EthereumAddress.fromHex(fromAddress);
    if (contractAddress == null) {
      // 发送原生币
      try {
        var txHash = await client.sendTransaction(
            credentials,
            Transaction(
              from: from,
              to: to,
              value: EtherAmount.fromInt(EtherUnit.gwei, 100000000),
              gasPrice: gasPriceV,
            ),
            chainId: chainId,
            fetchChainIdFromNetworkId: false);
        return txHash;
      } catch (e) {
        return Future.value(e.toString());
      }
    } else {
      ///发送衍生币 '0x04068DA6C83AFCFA0e13ba15A6696662335D5B75' 注意处理value精度
      final contractV = EthereumAddress.fromHex(contractAddress); // ERC20代币合约地址
      final abiCode = await rootBundle.loadString('assets/erc20.abi.json');
      final contract = DeployedContract(
          ContractAbi.fromJson(abiCode, 'erc20.abi'), contractV);
      final transferFuncation = contract.function('transfer');
      try {
        var txHash = await client.sendTransaction(
            credentials,
            Transaction.callContract(
                contract: contract,
                function: transferFuncation,
                parameters: [to, BigInt.from(100000)]),
            chainId: chainId,
            fetchChainIdFromNetworkId: false);
        return txHash;
      } catch (e) {
        return Future.value(e.toString());
      }
    }
  }

  // bool enableNext = false;
  // String btnText = 'Next Action';
  // String rpcurl = 'https://rpc.ankr.com/fantom/';
  // String mnemonic =
  //     'choice cousin pink square cloud love tank unfair industry state more front';

  // late ONTOWalletModel walletModel;

  // creatAccount(String mnemonic, String name, String password) async {
  //   String userName = name;
  //   String seed = bip39.mnemonicToSeedHex(mnemonic);
  //   print('seed====    $seed');
  //   var root = bip32.BIP32.fromSeed(hexToBytes(seed));
  //   var child = root.derivePath("m/44'/60'/0'/0/0");
  //   String privateKey = '0x${bytesToHex(child.privateKey!.toList())}';
  //   print('私钥: $privateKey');
  //   EthPrivateKey credentials = EthPrivateKey.fromHex(privateKey);
  //   EthereumAddress address = credentials.address;
  //   print('地址: $address');
  //   Wallet wallet = Wallet.createNew(credentials, password, Random());
  //   print('keystore: ${wallet.toJson()}');

  //   Web3Client client = Web3Client(rpcurl, Client());
  //   client.getChainId().then((value) {
  //     print('chainId $value');
  //   });

  //   client.getNetworkId().then((value) {
  //     print('networdId $value');
  //   });
  //   client.getBalance(address).then((value) {
  //     print(value.getInWei);
  //   });

  //   final chain = ONTOChainModel(
  //           chain: 'fantom',
  //           erc20type: 'frc20',
  //           chainID: '250',
  //           address: address.toString())
  //       .toJson();
  //   List<String> chains = [chain];
  //   walletModel = ONTOWalletModel(
  //       walletName: userName,
  //       evmAddress: address.toString(),
  //       mnemonic: mnemonic,
  //       keystore: wallet.toJson(),
  //       password: password,
  //       chains: chains);

  //   List<String> wallets = [walletModel.toJson()];
  //   ONTOCache.getInstance().setStringList('ONTOWallet1', wallets);
  //   // ONTOCache.getInstance().setString(wallets.toString(), "ONTOWallet");
  //   var walletsV = ONTOCache.getInstance().get("ONTOWallet1");

  //   print('我的成功 ${walletModel.toJson()}');
  //   print('我的hashCode ${walletModel.hashCode}');

  //   showToast('导入成功 ${walletModel.toJson}');

  //   //发送衍生币
  //   final toaddress =
  //       EthereumAddress.fromHex('0x67CCaFF28eC1e9d38eC18BA82835b27dB3f215cA');
  //   final fromaddress =
  //       EthereumAddress.fromHex('0x3dda64705be3b4d9c512b707ef480795f45070cc');
  //   final contractAddress = EthereumAddress.fromHex(
  //       '0x04068DA6C83AFCFA0e13ba15A6696662335D5B75'); // ERC20代币合约地址
  //   final abiCode = await rootBundle.loadString('assets/erc20.abi.json');

  //   final contract = DeployedContract(
  //       ContractAbi.fromJson(abiCode, 'erc20.abi'), contractAddress);
  //   final transferFuncation = contract.function('transfer');
  //   final balanceFunction = contract.function('balanceOf');

  //   final balance = await client.call(
  //       contract: contract, function: balanceFunction, params: [fromaddress]);
  //   print('We have ${balance.first} MetaCoins');

  //   try {
  //     var txHash = await client.sendTransaction(
  //         credentials,
  //         Transaction.callContract(
  //             contract: contract,
  //             function: transferFuncation,
  //             parameters: [toaddress, BigInt.from(100000)]),
  //         chainId: 250,
  //         fetchChainIdFromNetworkId: false);
  //     print('交易 $txHash');
  //   } catch (e) {
  //     print('我的错误 $e');
  //   }
  // }
}

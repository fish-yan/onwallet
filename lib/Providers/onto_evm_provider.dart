import 'dart:math';

import 'package:onto/Account/model/onto_wallet_model.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Utils/onto_common.dart';
import 'package:web3dart/web3dart.dart';
import 'package:bip39/bip39.dart' as bip39;
import 'package:bip32/bip32.dart' as bip32;
import 'package:web3dart/crypto.dart';
import 'package:http/http.dart';

class ONTOEVMProvider {
  bool enableNext = false;
  String btnText = 'Next Action';
  String rpcurl = 'https://rpc.ankr.com/fantom/';
  String mnemonic =
      'choice cousin pink square cloud love tank unfair industry state more front';

  late ONTOWalletModel walletModel;

  creatAccount(String mnemonic, String name, String password) async {
    String userName = name;
    String seed = bip39.mnemonicToSeedHex(mnemonic);
    print('seed====    $seed');
    var root = bip32.BIP32.fromSeed(hexToBytes(seed));
    var child = root.derivePath("m/44'/60'/0'/0/0");
    String privateKey = '0x${bytesToHex(child.privateKey!.toList())}';
    print('私钥: $privateKey');
    EthPrivateKey credentials = EthPrivateKey.fromHex(privateKey);
    EthereumAddress address = credentials.address;
    print('地址: $address');
    Wallet wallet = Wallet.createNew(credentials, password, Random());
    print('keystore: ${wallet.toJson()}');

    Web3Client client = Web3Client(rpcurl, Client());
    client.getChainId().then((value) {
      print('chainId $value');
    });

    client.getNetworkId().then((value) {
      print('networdId $value');
    });
    client.getBalance(address).then((value) {
      print(value.getInWei);
    });

    final chain = ONTOChainModel(
            chain: 'fantom',
            erc20type: 'frc20',
            chainID: '250',
            address: address.toString())
        .toJson();
    List<String> chains = [chain];
    walletModel = ONTOWalletModel(
        walletName: userName,
        evmAddress: address.toString(),
        mnemonic: mnemonic,
        keystore: wallet.toJson(),
        password: password,
        chains: chains);

    List<String> wallets = [walletModel.toJson()];
    ONTOCache.getInstance().setStringList('ONTOWallet1', wallets);
    // ONTOCache.getInstance().setString(wallets.toString(), "ONTOWallet");
    var walletsV = ONTOCache.getInstance().get("ONTOWallet1");

    print('我的成功 ${walletModel.toJson()}');
    print('我的hashCode ${walletModel.hashCode}');

    showToast('导入成功 ${walletModel.toJson}');

    // 发送原生币
    // EtherAmount gasprice = await client.getGasPrice();
    // print('gasprice ${gasprice.getInWei}');
    // var txHash = await client.sendTransaction(
    //     credentials,
    //     Transaction(
    //       from: address,
    //       to: EthereumAddress.fromHex(
    //           '0x67CCaFF28eC1e9d38eC18BA82835b27dB3f215cA'),
    //       value: EtherAmount.fromInt(EtherUnit.ether, 1),
    //       maxGas: 6000000,
    //       gasPrice: gasprice,
    //     ),
    //     chainId: 250,
    //     fetchChainIdFromNetworkId: false);
    // print('交易 $txHash');

    ///发送衍生币
    // final toaddress =
    //     EthereumAddress.fromHex('0x67CCaFF28eC1e9d38eC18BA82835b27dB3f215cA');
    // final fromaddress =
    //     EthereumAddress.fromHex('0x3dda64705be3b4d9c512b707ef480795f45070cc');
    // final contractAddress = EthereumAddress.fromHex(
    //     '0x04068DA6C83AFCFA0e13ba15A6696662335D5B75'); // ERC20代币合约地址
    // final abiCode = await rootBundle.loadString('assets/erc20.abi.json');

    // final contract = DeployedContract(
    //     ContractAbi.fromJson(abiCode, 'erc20.abi'), contractAddress);
    // final transferFuncation = contract.function('transfer');
    // final balanceFunction = contract.function('balanceOf');

    // final balance = await client.call(
    //     contract: contract, function: balanceFunction, params: [fromaddress]);
    // print('We have ${balance.first} MetaCoins');

    // try {
    //   var txHash = await client.sendTransaction(
    //       credentials,
    //       Transaction.callContract(
    //           contract: contract,
    //           function: transferFuncation,
    //           parameters: [toaddress, BigInt.from(100000)]),
    //       chainId: 250,
    //       fetchChainIdFromNetworkId: false);
    //   print('交易 $txHash');
    // } catch (e) {
    //   print('我的错误 $e');
    // }
  }
}

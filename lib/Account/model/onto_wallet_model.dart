// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ONTOWalletModel {
  String walletName;
  String evmAddress;
  String password;
  String keystore;
  String privateKey;
  String mnemonic;
  List<String> chains;
  ONTOWalletModel({
    required this.walletName,
    required this.evmAddress,
    required this.password,
    this.keystore = "",
    this.privateKey = "",
    this.mnemonic = "",
    required this.chains,
  });

  ONTOWalletModel copyWith({
    String? walletName,
    String? activeID,
    String? evmAddress,
    String? password,
    String? keystore,
    String? privateKey,
    String? mnemonic,
    List<String>? chains,
  }) {
    return ONTOWalletModel(
      walletName: walletName ?? this.walletName,
      evmAddress: evmAddress ?? this.evmAddress,
      password: password ?? this.password,
      keystore: keystore ?? this.keystore,
      privateKey: privateKey ?? this.privateKey,
      mnemonic: mnemonic ?? this.mnemonic,
      chains: chains ?? this.chains,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'walletName': walletName,
      'evmAddress': evmAddress,
      'password': password,
      'keystore': keystore,
      'mnemonic': mnemonic,
      'privateKey': privateKey,
      'chains': chains,
    };
  }

  factory ONTOWalletModel.fromMap(Map<String, dynamic> map) {
    // var chains = map["chains"];
    // List<String> chainList = List.from(chains);
    return ONTOWalletModel(
        walletName: map['walletName'] as String,
        evmAddress: map['evmAddress'] as String,
        password: map['password'] as String,
        keystore: map['keystore'] as String,
        privateKey: map['privateKey'] as String,
        mnemonic: map['mnemonic'] as String,
        chains: List<String>.from(
          (map['chains']),
        ));
  }

  String toJson() => json.encode(toMap());

  factory ONTOWalletModel.fromJson(String source) =>
      ONTOWalletModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ONTOWalletModel(walletName: $walletName, evmAddress: $evmAddress, password: $password, keystore: $keystore, mnemonic: $mnemonic, chains: $chains)';
  }

  String get activiteID {
    return evmAddress;
  }
}

///每条链
class ONTOChainModel {
  String? chain;
  String? erc20type;
  String? chainID;
  String? address;
  ONTOChainModel({
    this.chain,
    this.erc20type,
    this.chainID,
    this.address,
  });

  ONTOChainModel copyWith({
    String? chain,
    String? erc20type,
    String? chainID,
    String? address,
  }) {
    return ONTOChainModel(
      chain: chain ?? this.chain,
      erc20type: erc20type ?? this.erc20type,
      chainID: chainID ?? this.chainID,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chain': chain,
      'erc20type': erc20type,
      'chainID': chainID,
      'address': address,
    };
  }

  factory ONTOChainModel.fromMap(Map<String, dynamic> map) {
    return ONTOChainModel(
      chain: map['chain'] != null ? map['chain'] as String : null,
      erc20type: map['erc20type'] != null ? map['erc20type'] as String : null,
      chainID: map['chainID'] != null ? map['chainID'] as String : null,
      address: map['address'] != null ? map['address'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ONTOChainModel.fromJson(String source) =>
      ONTOChainModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ONTOChainModel(chain: $chain, erc20type: $erc20type, chainID: $chainID, address: $address)';
  }
}

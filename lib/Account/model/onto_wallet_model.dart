// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class ONTOWalletModel {
  String walletName;
  String evmAddress;
  String password;
  String keystore;
  String mnemonic;
  List<String> chains;
  ONTOWalletModel({
    required this.walletName,
    required this.evmAddress,
    required this.password,
    this.keystore = "",
    this.mnemonic = "",
    required this.chains,
  });

  ONTOWalletModel copyWith({
    String? walletName,
    String? activeID,
    String? evmAddress,
    String? password,
    String? keystore,
    String? mnemonic,
    List<String>? chains,
  }) {
    return ONTOWalletModel(
      walletName: walletName ?? this.walletName,
      evmAddress: evmAddress ?? this.evmAddress,
      password: password ?? this.password,
      keystore: keystore ?? this.keystore,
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

  @override
  bool operator ==(covariant ONTOWalletModel other) {
    if (identical(this, other)) return true;

    return other.walletName == walletName &&
        other.evmAddress == evmAddress &&
        other.password == password &&
        other.keystore == keystore &&
        other.mnemonic == mnemonic &&
        listEquals(other.chains, chains);
  }

  @override
  int get hashCode {
    return walletName.hashCode ^
        evmAddress.hashCode ^
        password.hashCode ^
        keystore.hashCode ^
        mnemonic.hashCode ^
        chains.hashCode;
  }

  String get activiteID {
    return evmAddress;
  }
}

///每条链
class ONTOChainModel {
  String chaintype;
  String erctype;
  String chainID;
  ONTOChainModel({
    required this.chaintype,
    required this.erctype,
    required this.chainID,
  });

  ONTOChainModel copyWith({
    String? chaintype,
    String? erctype,
    String? chainID,
  }) {
    return ONTOChainModel(
      chaintype: chaintype ?? this.chaintype,
      erctype: erctype ?? this.erctype,
      chainID: chainID ?? this.chainID,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaintype': chaintype,
      'erctype': erctype,
      'chainID': chainID,
    };
  }

  factory ONTOChainModel.fromMap(Map<String, dynamic> map) {
    return ONTOChainModel(
      chaintype: map['chaintype'] as String,
      erctype: map['erctype'] as String,
      chainID: map['chainID'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ONTOChainModel.fromJson(String source) =>
      ONTOChainModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'ONTOChainModel(chaintype: $chaintype, erctype: $erctype, chainID: $chainID)';

  @override
  bool operator ==(covariant ONTOChainModel other) {
    if (identical(this, other)) return true;

    return other.chaintype == chaintype &&
        other.erctype == erctype &&
        other.chainID == chainID;
  }

  @override
  int get hashCode => chaintype.hashCode ^ erctype.hashCode ^ chainID.hashCode;
}

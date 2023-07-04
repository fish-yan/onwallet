// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

class ONTOHomeModel {
  Map<String, dynamic> all_balance;
  List<ONTOTokenModel> token_list;
  List<Map<String, dynamic>> wallets;
  ONTOHomeModel({
    required this.all_balance,
    required this.token_list,
    required this.wallets,
  });

  ONTOHomeModel copyWith({
    Map<String, dynamic>? all_balance,
    List<ONTOTokenModel>? token_list,
    List<Map<String, dynamic>>? wallets,
  }) {
    return ONTOHomeModel(
      all_balance: all_balance ?? this.all_balance,
      token_list: token_list ?? this.token_list,
      wallets: wallets ?? this.wallets,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all_balance': all_balance,
      'token_list': token_list,
      'wallets': wallets,
    };
  }

  factory ONTOHomeModel.fromMap(Map<String, dynamic> map) {
    // print("我的" + map['all_balance']);

    List<Map<String, dynamic>> value =
        List<Map<String, dynamic>>.from(map['token_list']);
    List array = value.map(
      (e) {
        return ONTOTokenModel.fromMap(e);
      },
    ).toList();

    return ONTOHomeModel(
      all_balance: Map<String, dynamic>.from(map["all_balance"]),
      token_list: List<ONTOTokenModel>.from(array),
      wallets: List<Map<String, dynamic>>.from(map['token_list']),
    );
  }

  String toJson() => json.encode(toMap());

  factory ONTOHomeModel.fromJson(String source) =>
      ONTOHomeModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

class ONTOTokenModel {
  String token_name = '';
  String token_type = '';
  String contract_hash = '';
  String address = '';
  String amount = '';
  String currency = '';
  String icon = '';
  String gas_limit = '';
  String gas_price = '';
  String currency_price = '';
  ONTOTokenModel({
    required this.token_name,
    required this.token_type,
    required this.contract_hash,
    required this.address,
    required this.amount,
    required this.currency,
    required this.icon,
    required this.gas_limit,
    required this.gas_price,
    required this.currency_price,
  });

  ONTOTokenModel copyWith({
    String? token_name,
    String? token_type,
    String? contract_hash,
    String? address,
    String? amount,
    String? currency,
    String? icon,
    String? gas_limit,
    String? gas_price,
    String? currency_price,
  }) {
    return ONTOTokenModel(
      token_name: token_name ?? this.token_name,
      token_type: token_type ?? this.token_type,
      contract_hash: contract_hash ?? this.contract_hash,
      address: address ?? this.address,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      icon: icon ?? this.icon,
      gas_limit: gas_limit ?? this.gas_limit,
      gas_price: gas_price ?? this.gas_price,
      currency_price: currency_price ?? this.currency_price,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token_name': token_name,
      'token_type': token_type,
      'contract_hash': contract_hash,
      'address': address,
      'amount': amount,
      'currency': currency,
      'icon': icon,
      'gas_limit': gas_limit,
      'gas_price': gas_price,
      'currency_price': currency_price,
    };
  }

  factory ONTOTokenModel.fromMap(Map<String, dynamic> map) {
    return ONTOTokenModel(
      token_name: map['token_name'] as String,
      token_type: map['token_type'] as String,
      contract_hash: map['contract_hash'] as String,
      address: map['address'] as String,
      amount: map['amount'] as String,
      currency: map['currency'] as String,
      icon: map['icon'] as String,
      gas_limit: map['gas_limit'] as String,
      gas_price: map['gas_price'] as String,
      currency_price: map['currency_price'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ONTOTokenModel.fromJson(String source) =>
      ONTOTokenModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

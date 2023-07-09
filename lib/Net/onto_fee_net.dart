// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:onto/Net/ONTOHttpClient.dart';

class ONTOFeeClient {
  static Future<ONTOFeeModel> getFeeWithChainType(
      {required String chainType}) async {
    String url = '/S5/v2/ontoservice/transactions/eth/tx_fee?chain=$chainType';
    Map<String, dynamic> fee =
        await ONTOHttpClient().request(url, method: 'get');
    ONTOFeeModel feemodel = ONTOFeeModel.fromMap(fee);
    return Future.value(feemodel);
  }
}

class ONTOFeeModel {
  String? average;
  String? fast;
  String? fastest;
  String? maxPriorityFee;
  String? baseFee;
  ONTOFeeModel({
    this.average,
    this.fast,
    this.fastest,
    this.maxPriorityFee,
    this.baseFee,
  });

  ONTOFeeModel copyWith({
    String? average,
    String? fast,
    String? fastest,
    String? maxPriorityFee,
    String? baseFee,
  }) {
    return ONTOFeeModel(
      average: average ?? this.average,
      fast: fast ?? this.fast,
      fastest: fastest ?? this.fastest,
      maxPriorityFee: maxPriorityFee ?? this.maxPriorityFee,
      baseFee: baseFee ?? this.baseFee,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'average': average,
      'fast': fast,
      'fastest': fastest,
      'maxPriorityFee': maxPriorityFee,
      'baseFee': baseFee,
    };
  }

  factory ONTOFeeModel.fromMap(Map<String, dynamic> map) {
    return ONTOFeeModel(
      average: map['average'] != null ? map['average'] as String : null,
      fast: map['fast'] != null ? map['fast'] as String : null,
      fastest: map['fastest'] != null ? map['fastest'] as String : null,
      maxPriorityFee: map['maxPriorityFee'] != null
          ? map['maxPriorityFee'] as String
          : null,
      baseFee: map['baseFee'] != null ? map['baseFee'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ONTOFeeModel.fromJson(String source) =>
      ONTOFeeModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ONTOFeeModel(average: $average, fast: $fast, fastest: $fastest, maxPriorityFee: $maxPriorityFee, baseFee: $baseFee)';
  }
}

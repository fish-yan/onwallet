import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:onto/Utils/onto_common.dart';

class ONTOHttpClient {
  late Dio _dio;
  static final ONTOHttpClient _singletonRequestClient =
      ONTOHttpClient._internal();

  factory ONTOHttpClient() {
    return _singletonRequestClient;
  }

  Map<String, dynamic> httpHeaders = {
    'Accept': 'application/json,*/*',
    'Content-Type': 'application/json',
    'Language': "EN",
    "ONTO-DEVICE": "app",
    "ONTO-VERSION": "4.5.3",
    "PHONE-TYPE": "iPhone_11_PRO_MAX",
    "SYSTEM-TYPE": "IOS_15.6.1"
  };

  ONTOHttpClient._internal() {
    ///初始化 dio 配置
    var options = BaseOptions(
        baseUrl: "https://service-test.onto.app",
        connectTimeout: 10000,
        receiveTimeout: 10000,
        sendTimeout: 10000,
        headers: httpHeaders);
    _dio = Dio(options);
  }

  /// dio 本身提供了get 、post 、put 、delete 等一系列 http 请求方法,最终都是调用request,直接封装request就行
  Future<T?> request<T>(
    String url, {
    required String method,
    Map<String, dynamic>? queryParameters,
    dynamic data,
    Map<String, dynamic>? headers,
  }) async {
    try {
      Options options = Options(method: method);
      // ..method = method;
      // ..headers = headers;

      data = _convertRequestData(data);
      Response response = await _dio.request(url,
          queryParameters: queryParameters, data: data, options: options);

      return _handleResponse<T>(response);
    } catch (e) {
      ///创建 ApiException ，调用 onError，当 onError 返回为 true 时即错误信息已被调用方处理，则不抛出异常，否则抛出异常。
    }
    return null;
  }

  ///将请求 data 数据先使用 jsonEncode 转换为字符串，再使用 jsonDecode 方法将字符串转换为 Map。
  _convertRequestData(data) {
    if (data != null) {
      data = jsonDecode(jsonEncode(data));
    }
    return data;
  }

  ///请求响应内容处理
  T? _handleResponse<T>(Response response) {
    final data = response.data as Map<String, dynamic>;
    if (response.statusCode == 200) {
      ONTONetResponse res = ONTONetResponse(
          action: data["action"],
          error: data["error"],
          Desc: data["Desc"],
          Result: data["Result"]);
      return res.Result as T;
    } else {
      showToast(data["Desc"]);
    }
    return null;
  }
}

class ONTONetResponse<T> {
  String? action;
  String? error;
  String? Desc;
  T? Result;

  ONTONetResponse({
    this.action,
    this.error,
    this.Desc,
    this.Result,
  });
}

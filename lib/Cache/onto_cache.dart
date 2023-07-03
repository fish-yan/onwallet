import 'package:shared_preferences/shared_preferences.dart';

class ONTOCache {
  SharedPreferences? prefs;
  ONTOCache._() {
    init();
  }

  static ONTOCache? _instance;
  ONTOCache._pre(SharedPreferences prefs) {
    this.prefs = prefs;
  }

  ///预初始化，防止在使用get时，prefs还未完成初始化
  static Future<ONTOCache> preInit() async {
    if (_instance == null) {
      var prefs = await SharedPreferences.getInstance();
      _instance = ONTOCache._pre(prefs);
    }
    return _instance!;
  }

  static ONTOCache getInstance() {
    _instance ??= ONTOCache._();
    return _instance!;
  }

  void init() async {
    prefs ??= await SharedPreferences.getInstance();
  }

  setString(String key, String value) {
    if (prefs != null) {
      prefs!.setString(key, value);
    }
  }

  setDouble(String key, double value) {
    if (prefs != null) {
      prefs!.setDouble(key, value);
    }
  }

  setInt(String key, int value) {
    if (prefs != null) {
      prefs!.setInt(key, value);
    }
  }

  setBool(String key, bool value) {
    if (prefs != null) {
      prefs!.setBool(key, value);
    }
  }

  setStringList(String key, List<String> value) {
    if (prefs != null) {
      prefs!.setStringList(key, value);
    }
  }

  List<String>? getStringList(String key) {
    if (prefs != null) {
      return prefs!.getStringList(key);
    }
    return null;
  }

  int? getInt(String key) {
    if (prefs != null) {
      return prefs!.getInt(key);
    }
    return null;
  }

  String? getString(String key) {
    if (prefs != null) {
      return prefs!.getString(key);
    }
    return null;
  }

  Object? get<T>(String key) {
    if (prefs != null) {
      return prefs!.get(key);
    }
    return null;
  }
}

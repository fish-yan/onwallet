import 'package:flutter/material.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Providers/theme_provider.dart';
import 'package:onto/Tab/onto_tabbar.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';

import 'Utils/onto_common.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    YHSizeFit.initlize();
    ONTOCache.preInit();
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ],
        child: Consumer<ThemeProvider>(
          builder: (context, value, child) {
            return MaterialApp(
              title: 'ONTO Wallet',
              theme: value.getTheme(),
              darkTheme: value.getTheme(isDart: true),
              themeMode: value.getThemeModel(),
              routes: AppRoute.routes,
              home: const ONTOTaBar(),
            );
          },
        ));
  }
}

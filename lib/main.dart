import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:onto/Cache/onto_cache.dart';
import 'package:onto/Custom/onto_btn.dart';
import 'package:onto/Providers/onto_wallets_provider.dart';
import 'package:onto/Providers/theme_provider.dart';
import 'package:onto/Tab/onto_tabbar.dart';
import 'package:onto/Utils/yh_sizeFit.dart';
import 'package:provider/provider.dart';

import 'Utils/onto_common.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ChangeNotifierProvider(create: (context) => ONOTWalletsProvider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    ONTOCache.preInit().then((value) {
      context.read<ONOTWalletsProvider>().getCurrentWallet();
    });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    YHSizeFit.initlize();

    return Consumer<ThemeProvider>(
      builder: (context, value, child) {
        return MaterialApp(
          title: 'ONTO Wallet',
          theme: value.getTheme(),
          darkTheme: value.getTheme(isDart: true),
          themeMode: value.getThemeModel(),
          routes: AppRoute.routes,
          home: const ONTOTaBar(),
          navigatorKey: navigatorKey,
          builder: FToastBuilder(),
        );
      },
    );
  }
}

class ONTOGuidePage extends StatelessWidget {
  const ONTOGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ONTOBtn(
        '导入钱包',
        enable: true,
        onPressed: () {
          Navigator.of(context).pushReplacementNamed('/MainPage');
        },
      ),
    );
  }
}

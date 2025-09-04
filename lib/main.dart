import "package:flutter/material.dart";
import "package:hayzok_app/pages/detail_page.dart";
import "package:hayzok_app/pages/info_page.dart";
import "package:hayzok_app/pages/main_page.dart";
import "package:hayzok_app/pages/sketch_page.dart";
import "package:hayzok_app/utils/my_routes.dart";
import "package:hayzok_app/utils/my_theme.dart";

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      darkTheme: MyTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: MyRoutes.mainPageRoute,
      routes: {
        MyRoutes.mainPageRoute: (context) => MainPage(),
        MyRoutes.infoPageRoute: (context) => InfoPage(),
        MyRoutes.sketchPageRoute: (context) => SketchPage(),
        MyRoutes.detailPageRoute: (context) => DetailPage(),
      },
    );
  }
}

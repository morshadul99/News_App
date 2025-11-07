import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_apps/features/home/screens/home_screens.dart';
import 'package:news_apps/features/home/screens/splash_screen.dart';
import 'package:news_apps/routes/routes.dart';
import 'package:news_apps/routes/routes_names.dart';
import 'package:news_apps/utils/app_colors.dart';



void main(){

  runApp(NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      debugShowCheckedModeBanner: false,


      theme: ThemeData(

        primaryColor: App_Colors.primary_color

      ),
      initialRoute: RoutesName.splash,
      getPages: Routes.routes(),

      defaultTransition: Transition.fadeIn,

    );
  }
}

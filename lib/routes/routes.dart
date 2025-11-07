import 'package:get/get.dart';
import 'package:news_apps/features/home/screens/headlineDetails.dart';
import 'package:news_apps/features/home/screens/home_screens.dart';
import 'package:news_apps/features/home/screens/news_details.dart';
import 'package:news_apps/features/home/screens/splash_screen.dart';
import 'package:news_apps/routes/routes_names.dart';

class Routes{

  static routes()=>[

    
    GetPage(

        name: RoutesName.splash,
        page: ()=> splash_screen(),
    ),
    GetPage(

        name: RoutesName.home,
        page: ()=>HomeScreen(),
    ),
    GetPage(
        name: RoutesName.details,
        page: ()=>news_details()
    ),

    GetPage(
        name: RoutesName.headlineDetails,
        page: ()=>Headlinedetails(),
    )


  ];

}
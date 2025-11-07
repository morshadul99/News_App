import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_apps/features/home/screens/home_screens.dart';
import 'package:news_apps/routes/routes_names.dart';
import 'package:news_apps/utils/app_colors.dart';
import 'package:news_apps/utils/images.dart';


class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {

  @override
  void initState() {

    Future.delayed(Duration(seconds: 3),(){

//      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>HomeScreen()));

      Get.offNamed(RoutesName.home);

    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        
        body: Center(
          child: Column(
      
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
      
              Container(
                  height: 200,
                  width: 200,
                  child: Image(image: AssetImage("assets/images/logo.png"))
              ),
              SizedBox(height: 12,),
              Text("BNC NEWS",style: TextStyle(color: App_Colors.primary_color,fontSize: 30,fontWeight: FontWeight.w700),),
      
              SizedBox(height: 12,),
      
              CircularProgressIndicator()
            ],
          ),
        ),
        
      ),
    );
  }

  // functions here





}

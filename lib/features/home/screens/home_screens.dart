import 'dart:convert';


import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:news_apps/common/custom_widgets/icons/icon.dart';
import 'package:news_apps/data/api/api_client.dart';
import 'package:news_apps/features/home/controller/home_controller.dart';
import 'package:news_apps/features/home/model/news_model.dart';
import 'package:news_apps/features/home/repository/home_repository.dart';
import 'package:news_apps/features/home/screens/headlineDetails.dart';
import 'package:news_apps/features/home/screens/news_details.dart';
import 'package:news_apps/routes/routes_names.dart';
import 'package:news_apps/utils/app_colors.dart';
import 'package:news_apps/utils/dimentions.dart';
import 'package:news_apps/utils/images.dart';
import 'package:news_apps/utils/styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {


  //inject dependancy here
  final HomeController homeController = Get.put(HomeController(homeRepository: HomeRepository()));


  //scrollController
  ScrollController _scrollController = ScrollController();
  
  @override
  void initState() {
    
    _scrollController.addListener(() {

      if(_scrollController.position.pixels == _scrollController.position.maxScrollExtent){


        Get.find<HomeController>().pageIncreement();
        Get.find<HomeController>().getNewsAllData();

      }

    },);
    
    // TODO: implement initState
    super.initState();
  }

 // Carrosel controller
  final CarouselController _controller = CarouselController();
  int activeIndex = 0;


  @override
  Widget build(BuildContext context) {
    // Controller inject করা

    return GetBuilder<HomeController>(builder: (homeController){

      return Scaffold(

appBar: AppBar(

  backgroundColor: App_Colors.primary_color,
  title: homeController.isSearch?

  Container(
    width: Get.width*0.75,
    height: Get.height*0.05,
    decoration: BoxDecoration(
      color: Colors.white,
      border: BoxBorder.all(width: 1,color: Colors.white),
      borderRadius: BorderRadius.circular(30),
    ),
    child: TextField(

      controller: homeController.searchTextController,
      decoration: InputDecoration(

        contentPadding: EdgeInsets.fromLTRB(16, 0, 0, 12),
        border: InputBorder.none,
        hintText: "search news...",
        hintStyle: TextStyle(color: Colors.black54),
        suffixIcon: InkWell(
            onTap: () {

              homeController.searchTextController.clear();

            },
            child: Icon(AppIcons.remove_icon,color: App_Colors.primary_color,)),


      ),
      onSubmitted: (value) {

        homeController.getNewsAllData();

      },

    ),
  ): Text("News Apps",style: nunitoBold.copyWith(color: Colors.white)),


  // action button start now
  actions: [
    InkWell(

        onTap: () {

          homeController.setSearch();

        },

        child: Icon(AppIcons.search_icon,color: Colors.white,)
    ),

    InkWell(
        onTap: () {

          Get.defaultDialog(

              title: "Choose an option",
              content: DropdownButton<String>(

                  items: [

                    DropdownMenuItem(child: Text("publishedAT"),value: "publishedAT",),
                    DropdownMenuItem(child: Text("popularity"),value: "popularity",),
                    DropdownMenuItem(child: Text("relevancy"),value: "relevancy",),

                  ],
                  hint: Text("Filter"),
                  onChanged: (String? value){

                    homeController.getFilterData(value!);

                  }
              )

          );

        },
        child: Padding(
          padding: EdgeInsets.fromLTRB(10, 0, 10,0),
          child: Icon(AppIcons.filter_icon,color: Colors.white,),
        )),



  ],
),

        resizeToAvoidBottomInset: false,

        body:  Container( // if above 2 conditions was false then return news data here

      padding: EdgeInsets.symmetric(horizontal: Dimentions.paddingSizeDefault),



      width: double.infinity,

      decoration: BoxDecoration(


      ),

      child: Column(

      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [


        SizedBox(height: 10,),
      //breaking news sections start now
      Container(


      height: Get.height*0.26,
      decoration: BoxDecoration(

      // image: DecorationImage(image: AssetImage(Images.breaking_news_banner),fit: BoxFit.cover),
      // color: App_Colors.primary_color,
      ),
      child:homeController.headlineList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

        CarouselSlider.builder(
            itemCount: homeController.headlineList.length,
            itemBuilder: (context, index, realIndex) {


              return InkWell(

                onTap: () {

                  
                  // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Headlinedetails()));

                  homeController.newsDetailsIndex(index);
                  Get.toNamed(RoutesName.headlineDetails);


                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(homeController.headlineList[index].urlToImage??"",
                      fit: BoxFit.cover, width: double.infinity),
                ),
              );
            },

            options: CarouselOptions(
              height: Get.height*0.22,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              enlargeCenterPage: true,
              onPageChanged: (index, reason) =>
                  setState(() => activeIndex = index),
            ),
          ),
          const SizedBox(height: 16),
          AnimatedSmoothIndicator(
            activeIndex: activeIndex,
            count: homeController.headlineList.length,
            effect: const ExpandingDotsEffect(
              activeDotColor: Colors.blueAccent,
              dotHeight: 10,
              dotWidth: 10,
            ),
          ),
        ],
      ),
      ),
      SizedBox(height: 12,),

      Text("All News",style: nunitoMedium,),

      SizedBox(height: 12,),

      // all news show start here
      Expanded(


      child: homeController.newsList.isEmpty?Center(child: CircularProgressIndicator()): ListView.builder(

      controller: _scrollController,
      itemCount: homeController.newsList.length ,
      itemBuilder: (context,index){

      final news = homeController.newsList[index];

      return InkWell(

      onTap: () {

      homeController.newsDetailsIndex(index);
      // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>news_details()));
      Get.toNamed(RoutesName.details);
      },

      child: Card(

      child: ListTile(

      title: Text(
      news.title??"",style: nunitoMedium.copyWith(color: App_Colors.primary_color),

      maxLines: 2,
      ),

      subtitle: Text(news.description??"",

      overflow: TextOverflow.ellipsis,
      maxLines: 3,
      ),

      leading: Image(image: NetworkImage(news.urlToImage??""),fit: BoxFit.cover,height: 80,width: 100,),


      ),
      ),
      );

      },
      ),
      ),

      homeController.isloading== true && homeController.pageNo !=1?Center(child: CircularProgressIndicator()):SizedBox(),

      ],
      ),

      )

      ,


      );


    });


  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_apps/common/custom_widgets/icons/icon.dart';
import 'package:news_apps/features/home/controller/home_controller.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/dimentions.dart';
import '../../../utils/styles.dart';

class Headlinedetails extends StatelessWidget {
  const Headlinedetails({super.key});

  @override
  Widget build(BuildContext context) {

    return GetBuilder<HomeController>(builder: (controller){


      var headlinenNews = controller.headlineList[controller.newsdetailsIndex];

      return Scaffold(


        appBar: AppBar(

          leading: InkWell(

            onTap: () {
              Get.back();
            },
              child: Icon(AppIcons.arrow_back_icon,color: Colors.white,)),
          backgroundColor: App_Colors.primary_color,
          title: Text("Breaking News",style: nunitoBold.copyWith(color: Colors.white),),
        ),

        body: Container(
          width: double.infinity,

          decoration: BoxDecoration(),
          child: Column(
            children: [
              SizedBox(
                height: Get.height * 0.26,
                width: double.infinity,

                child: controller.headlineList.isEmpty
                    ? Center(child: CircularProgressIndicator())
                    : Image.network(
                  "${headlinenNews.urlToImage}",
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 12),

              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimentions.paddingSizeDefault,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      headlinenNews.title ?? "",
                      textAlign: TextAlign.justify,
                      style: nunitoBold,
                    ),

                    SizedBox(height: 10),

                    Text("source : ${headlinenNews.source!.name??""}"),
                    SizedBox(height: 10,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: 'Author : ',
                                style: nunitoRegulaar.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text: "${headlinenNews.author}"
                                    .split('')
                                    .take(16)
                                    .join(),
                                style: nunitoRegulaar.copyWith(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Text(
                          timeago.format(
                            DateTime.parse(
                              headlinenNews.publishedAt.toString(),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    InkWell(
                      onTap: () {

                        _launchInWebView(
                          Uri.parse(headlinenNews.url.toString()),
                        );
                        // print("Link not working now ");
                      },
                      child: Text(
                        "${headlinenNews.url.toString()}",
                        style: TextStyle(color: App_Colors.primary_color),
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      headlinenNews.description ?? "",
                      style: nunitoRegulaar,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

      );



    });


  }
  //dart code here
  //search news on webView
  Future<void> _launchInWebView(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }

}

import 'package:timeago/timeago.dart' as timeago;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:news_apps/common/custom_widgets/icons/icon.dart';
import 'package:news_apps/features/home/controller/home_controller.dart';
import 'package:news_apps/utils/app_colors.dart';
import 'package:news_apps/utils/dimentions.dart';
import 'package:news_apps/utils/styles.dart';
import 'package:url_launcher/url_launcher.dart';

class news_details extends StatefulWidget {
  const news_details({super.key});

  @override
  State<news_details> createState() => _news_detailsState();
}

class _news_detailsState extends State<news_details> {
  final time = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (homeController) {
        var newsDetails =
            homeController.newsList[homeController.newsdetailsIndex];

        return Scaffold(
          appBar: AppBar(
            backgroundColor: App_Colors.primary_color,

            leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: Icon(AppIcons.arrow_back_icon, color: Colors.white),
            ),
            title: Text(
              "News Details",
              style: nunitoBold.copyWith(color: Colors.white),
            ),
          ),

          body: Container(
            width: double.infinity,

            decoration: BoxDecoration(),
            child: Column(
              children: [
                SizedBox(
                  height: Get.height * 0.26,
                  width: double.infinity,

                  child: homeController.newsList.isEmpty
                      ? Center(child: CircularProgressIndicator())
                      : Image.network(
                          "${newsDetails.urlToImage}",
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
                        newsDetails.title ?? "",
                        textAlign: TextAlign.justify,
                        style: nunitoBold,
                      ),

                      SizedBox(height: 10),

                      Text("source : ${newsDetails.source!.name??""}"),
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
                                  text: "${newsDetails.author}"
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
                                newsDetails.publishedAt.toString(),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      InkWell(
                        onTap: () {

                          _launchInWebView(
                            Uri.parse(newsDetails.url.toString()),
                          );
                          // print("Link not working now ");
                        },
                        child: Text(
                          "${newsDetails.url.toString()}",
                          style: TextStyle(color: App_Colors.primary_color),
                        ),
                      ),

                      SizedBox(height: 12),

                      Text(
                        newsDetails.description ?? "",
                        style: nunitoRegulaar,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //dart code here
  //search news on webView
  Future<void> _launchInWebView(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }


}

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_apps/features/home/model/news_model.dart';
import 'package:news_apps/features/home/repository/home_repository.dart';

class HomeController extends GetxController implements GetxService  {

  // an constructor create for homerepository
  final HomeRepository homeRepository;
  HomeController({required this.homeRepository});



  List<NewsModel> _newsList = [];
  List<NewsModel> get newsList => _newsList;


  List<NewsModel> _headlineList = [];
  List<NewsModel> get headlineList => _headlineList;




  int _pageNo = 1;
  int get pageNo=>_pageNo;
  set pageNo (int value){

    pageNo = value;
    update();
  }

  int _pageSize = 10;


  bool _isLoading  = false;
  bool get isloading  => _isLoading;


  //dropdownmenu method
  String _selectedText = "publishedAT";

  getFilterData(String filter){

    _selectedText = filter;
    _newsList.clear();
    _pageNo = 1;
    getNewsAllData();

    Get.back();

  }

  //newsdetails show data

  int newsdetailsIndex = 0;

  newsDetailsIndex(int index){

    newsdetailsIndex = index;

    update();

  }


// page increement for paginations method
  pageIncreement(){

    _pageNo ++;

    update();
  }


  TextEditingController searchTextController = TextEditingController();

  bool _isSearch = false;
  bool get isSearch =>_isSearch;

 void setSearch(){

  _isSearch =! _isSearch;
  update();

  }

// all news data get response here
  Future<void> getNewsAllData()async{

    try{

      _isLoading = true;

      update();

      var response = await homeRepository.getAllNews(page: _pageNo, pageSize: _pageSize, searchText: searchTextController.text.isEmpty? "sports":searchTextController.text,sortBy: _selectedText); // call to api for get request

      if(response.statusCode==200){

        Map<String,dynamic> json = jsonDecode(response.body);

        List<dynamic> body = json["articles"];

        List<NewsModel> articlesList = body.map((item)=>NewsModel.fromJson(item)).toList();

        _newsList = articlesList;

        update();


        print("Data loaded ${_newsList.length}");

      }else{

        print("Not found data ${response.statusCode}");
      }

    }catch(e){

      print("Error fetching news: $e");
    }finally{

      _isLoading = false;
    }

    update();

  }

  // end now getAll news data


  //start headline news data

  Future<void>getHeadlineNewsData()async{

   try{

     _isLoading = true;
     update();

     var headline_response = await homeRepository.getHedlineNews();

     if(headline_response.statusCode==200){

       Map<String, dynamic> json = jsonDecode(headline_response.body);

       List<dynamic> body = json['articles'];

       List<NewsModel> headlineList  = body.map((item)=>NewsModel.fromJson(item)).toList();

       _headlineList = headlineList;
       update();

       print("Data Loaded ${headlineList.length}");


     }else{

       print("Not found headlines data ${headline_response.statusCode}");
     }

   }catch(e){

     print("Errors fetching headlines : $e ");
   }finally{

     _isLoading = false;
  }
  update();

  }





  @override
  void onInit() {

   getHeadlineNewsData();
    getNewsAllData();

    // TODO: implement onInit
    super.onInit();
  }







}
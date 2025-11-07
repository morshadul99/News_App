import 'package:http/http.dart' as http;
import 'package:news_apps/utils/app_constants.dart';

class HomeRepository {


  String url =
      "https://newsapi.org/v2/everything?q=sports&apiKey=c84bc01a42864e49acb50425daccbf32";


  
  getAllNews( { int? page, int? pageSize, String? searchText, sortBy})async{
    
    var response = await http.get(Uri.parse("${App_Constants.base_url}everything?q=${searchText}&sortBy=${sortBy}&page=${page}&pageSize=${pageSize}&apiKey=${App_Constants.api_key}"));

    return response;

  }

  getHedlineNews()async{

    var response = await http.get(Uri.parse("${App_Constants.base_url}top-headlines?country=us&apiKey=c84bc01a42864e49acb50425daccbf32"));

    return response;

  }

  
}
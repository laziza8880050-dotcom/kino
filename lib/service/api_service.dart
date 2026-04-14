import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:kino/model/kino_model.dart';

class ApiService {
  static final String topkino ="https://imdb236.p.rapidapi.com/api/imdb/cast/nm0000190/titles";
  static  final String rapikey = "5e269e0650mshf10fa21fc1e0d2cp1d2995jsna7b98ad41ebd";
  static Future<List<KinoModel>> getTopMovies()async{try {
    final response = await http.get(Uri.parse(topkino), headers: {"x-rapidapi-key" : rapikey});
    if (response.statusCode>= 200 && response.statusCode<300) {
      List<dynamic> data = json.decode(response.body);
      return data.map((element) =>KinoModel.fromJson(element)).toList();
      
    }else{
      throw HttpException(response.body);
    

    
  }  
  }on SocketException catch(_){
    throw SocketException('no inter');
  }on TimeoutException catch(_){
    throw TimeoutException('chek your internet !');
  }on HttpException catch(_){
    throw HttpException("try again");
  }catch(error, stack ){
    print('error');
    throw Exception("try again");
  }
    
  }
}
import 'dart:convert';

import 'package:http/http.dart' as http;


class netwrok{

  static Future<List<dynamic>>   fun_parse_decode_two_lineWala(String url) async{

    var dumU= await http.get(Uri.parse( url));
    // print(dumU.body.toString());
    List<dynamic> UsersVar = jsonDecode(dumU.body);
    //print(UsersVar[0]['address']['city']);
    return UsersVar;
  }
}
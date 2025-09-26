import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_json_to_convert_twentythree_advance_json/modelApiPrayer/modelApi.dart';

class design extends StatelessWidget{

  userModelList uList;
  design(this.uList);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body:
      Card(color: Colors.cyanAccent, shadowColor: Colors.redAccent,
        child:
        ListTile(
          title:    Text(uList.name),
          subtitle: Text(uList.address),
          trailing: Text(uList.id.toString()),
          leading:Text(uList.id.toString()),),
      ),



    );
  }

}
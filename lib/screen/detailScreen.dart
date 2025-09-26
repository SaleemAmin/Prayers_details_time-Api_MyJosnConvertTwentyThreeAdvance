import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_json_to_convert_twentythree_advance_json/modelApiPrayer/modelApi.dart';

class goToDetailScreen extends StatelessWidget{
  userModelList uList;



  goToDetailScreen(this.uList);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('detailCcreenOpenClick krna pr '),),
      body:
      Container(
        alignment: Alignment.center,
        child: Text(
          'details screen open $uList.id \ nam show krna ka lia $uList.name \ address show ho gia ha $uList.address'
        //    "Date =  ${p.date} && Fajr = ${p.fajr}"
        ),
      ),



    );
  }

}
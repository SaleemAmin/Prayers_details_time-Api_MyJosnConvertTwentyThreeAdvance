import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_json_to_convert_twentythree_advance_json/constant/constant.dart';
import 'package:my_json_to_convert_twentythree_advance_json/network/network.dart';
import 'package:my_json_to_convert_twentythree_advance_json/widget/design.dart';

import '../modelApiPrayer/modelApi.dart';
import 'detailScreen.dart';
class home extends StatefulWidget{
  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {

  // List<modelPrayerApi> model_obj_say_here= [];
  List<userModelList> uList=[];
  @override
  void initState(){
    super.initState();
    dumUsers();
   //  showScreenFun2();
    //setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(backgroundColor: Colors.red,title: Text('API'),),
      body: Container(color: Colors.purpleAccent,
        child: ListView(children: [
          ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: uList.length,
              itemBuilder: (BuildContext context, int index){
                return
                  InkWell(child: design(uList[index]),
                  onTap: ()=> goToDetailScreen(uList[index]),
                  );
//is ka design ko odhr bhej dia new class ma our return ma cal kr li os ka ander dia arr q ka array ka ander he to vo data ha jo odhr listview.buider dia ha to os ko vaha constructor ma store kisi varible ma store our type ho gi prayer jani prayer api ka motabik to constructor ka ander sari values a gi ha p ka ander ab os ko p.fajr is traah call kr ka design ka ander show kr dakty ha
//agar akk class ka daata ya list vagara koi bhi chiz kisi our class ma sned krni ha ak to hota ya var vagara os class ko cll kr ka rakh dia to odhr fun ka andeer () parameter ma vo varible koi our da kr odhr fetch kr ka store dosra agar arr vagara ha to os ko bhi vahi ander dia pr sath indecx bhi hoa agar exist wahi open krna ho jis pr click kia ha to index llazmi ha our os class yani dosri ma constructor bna kr kisi var ma store lakin type vahi ho gi jo pahlay ham na dia hoa tha pahli class ma jasy list ki type modelPrayer thi to dosri classes ma bhi jb os ko send kra ga to type same he rhay gi  l

                  // Card(color: Colors.cyanAccent, shadowColor: Colors.redAccent,
                  //   child: ListTile(
                  //     title:    Text(uList[index].name),
                  //     subtitle: Text(uList[index].address),
                  //     trailing: Text(uList[index].id.toString()),
                  //     leading:Text(uList[index].id.toString()),),
                  // );
              }
              )
        ],
        ),
      ),
    );
}
  // convertInDay() async {
  //Future<List<dynamic>>
  dumUsers()async{

    List<dynamic> UserVar  = await  netwrok.fun_parse_decode_two_lineWala(constant().dumUserLinkApi);

       uList =  userModelList.for_add_modelVar_fetchSaApiKaAnderWaly_return_Arr_2funOdhr(UserVar);

   // return UsersVar;
  }

 // dumUsers2()async{

    //setState(() {

    //});
  //}
}


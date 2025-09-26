class userModelList {
  int id;  String name, address;

  userModelList(this.id, this.name, this.address);

 static  List<userModelList>
 for_add_modelVar_fetchSaApiKaAnderWaly_return_Arr_2funOdhr (List<dynamic> ListOfUser)  {
    List <userModelList> uList=[];

  //  List<dynamic> usrList = await ListOfUser();
    for (final onyByOne in ListOfUser) {
      int id = onyByOne['id'];
      String name = onyByOne['name'];
      String address = onyByOne['address']['city'];

      userModelList uM = userModelList(id, name, address);
       uList.add(uM);

    }
    return uList;
  }



}


class Prayer{
  String fajr , dhuhr , asr , maghrib , isha, date ;

  Prayer(this.fajr, this.dhuhr, this.asr, this.maghrib, this.isha , this.date);

  static List<Prayer> getMonthData(Map<String , dynamic> serverData){
    List<Prayer> monthData = [];
    for(final day in serverData['data']){
      String fajr = day['timings']['Fajr'];
      String dhuhr = day['timings']['Dhuhr'];
      String asr = day['timings']['Asr'];
      String maghrib = day['timings']['Maghrib'];
      String isha = day['timings']['Isha'];
      String date = day['date']['readable'];
      Prayer p = Prayer(fajr, dhuhr, asr, maghrib, isha , date);
      monthData.add(p);
    }

    return monthData;
  }

}
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  runApp(new MaterialApp(home: new SecondMenu()));
}

class WineModule  {
  String id;
  String name;
  String pid;
  List<dynamic> path;
  List<dynamic> son_list;
  String shopId;
  String nameEn;
  String sort;
  String status;
//   List<dynamic> pic;

  WineModule({
    this.id,
    this.name,
    this.pid,
    this.path,
    this.son_list,
    this.shopId,
    this.nameEn,
    this.sort,
    this.status,
//    this.pic,
  });

  factory WineModule.FromJson(Map<String, dynamic> json) {
    return WineModule(
      id: json['id'] as String,
      name: json['name'] as String,
      pid: json['pid'] as String,
      path: json['path'] as List<dynamic>,
      son_list: json['son_list'] as List<dynamic>,
      shopId:json['shop_id'] as String,
      nameEn:json['name_en'] as String,
      sort:json['sort'] as String,
      status:json['status'] as String,
//      pic:json['pic'] as List<dynamic>,
      //new Map<String, dynamic>.from(body)
    );
  }
}

class SecondMenuPage extends StatelessWidget {
   String wineName;
    String wineId;
   List sonList;
   List twoCatalogList;
   List twoLength;
   SecondMenuPage(this.sonList);

  @override
  Widget build(BuildContext context) {

    return Center(
//        child: new Text("名字：$wineName--id:$wineId--$sonList"),
        child:Align(
          alignment: Alignment.center,
          child:new ListView.builder(
            itemCount:sonList.length,
            itemBuilder: (BuildContext context, int index) {
              twoCatalogList = sonList.map((json) => WineModule.FromJson(json)).toList();

              print(sonList[index]);
              print(sonList);
              print(twoCatalogList[index]);
              return OneCatalogWidget(twoCatalogList[index]);
            },

          ),
        )
    );
  }

}


class SecondMenu extends StatefulWidget {


  static String tag = 'second_menu_page';
  @override
  _SecondMenuPage createState() => _SecondMenuPage();
}
class _SecondMenuPage extends State<SecondMenu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: new Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/home/homebg.jpg"),
                fit: BoxFit.fill,
              ),
            ),
    )
      ),
    );
  }
}
class OneCatalogWidget extends StatelessWidget {
  WineModule wineModule;

  OneCatalogWidget(this.wineModule);

  @override
  Widget build(BuildContext context) {
    return  new Align(
      alignment: FractionalOffset.bottomRight,
      child: ListTile(
        leading: new Icon(
          Icons.fiber_manual_record,
          size: 10,
          color: Color.fromARGB(255, 148, 126, 101),
        ),
        title: new Text(wineModule.name, style: new TextStyle(
          color: Color.fromARGB(255, 148, 126, 101),
          fontSize: 30.0,
          fontWeight: FontWeight.w600,
        ),
        ),
//        onTap: () {
//            Navigator.push(
//              context,
//              MaterialPageRoute(
//                builder: (context) =>
//                    SecondMenuPage(wineModule.son_list,),
//              ),
//            );
//        },
      ),
    );
  }
}




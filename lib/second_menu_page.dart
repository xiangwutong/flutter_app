import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'son_page.dart';
import 'home_page.dart';


void main() {
  List<dynamic>? sonList;
  runApp(

      new MaterialApp(home: new SecondMenu(sonList)));
}

class WineModule {
  String? id;
  String? name;
  String? pid;
  List<dynamic>? path;
  List<dynamic>? son_list;
  String? shopId;
  String? nameEn;
  String? sort;
  String? status;
  List<dynamic>? pic;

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
    this.pic,
  });

  factory WineModule.FromJson(Map<String, dynamic> json) {
    return WineModule(
      id: json['id'] as String?,
      name: json['name'] as String?,
      pid: json['pid'] as String?,
      path: json['path'] as List<dynamic>?,
      son_list: json['son_list'] as List<dynamic>?,
      shopId: json['shop_id'] as String?,
      nameEn: json['name_en'] as String?,
      sort: json['sort'] as String?,
      status: json['status'] as String?,
      pic: json['pic'] as List<dynamic>?,
      //new Map<String, dynamic>.from(body)
    );
  }
}

//class SecondMenuPage extends StatelessWidget {
//
//
//}


class SecondMenu extends StatefulWidget {
  final List<dynamic>? sonList;
  SecondMenu(this.sonList);

  static String tag = 'second_menu_page';

  @override
  _SecondMenuPage createState() => _SecondMenuPage(this.sonList);
}

class _SecondMenuPage extends State<SecondMenu> {
  String? wineName;
  String? wineId;
  List<dynamic>? sonList;
  List<dynamic>? twoCatalogList;

  _SecondMenuPage(this.sonList);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: new Stack(
        children: <Widget>[
          new Center(
            child: new Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/home/homebg.jpg"),
                  fit: BoxFit.fill,
                ),
              ),
              child:new CustomScrollView(
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: Container(
                      width:225.0,
                      height:225.0,
                      margin: EdgeInsets.fromLTRB(0, 150, 0, 50),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage("https://930bar-test.oss-cn-beijing.aliyuncs.com/Public/Uploads/ShopLogo/5c316bdc8218d.png",),
                          fit: BoxFit.fitHeight,
                          alignment: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
                  SliverFixedExtentList(
                      delegate: SliverChildBuilderDelegate((BuildContext, int index){
                        twoCatalogList = sonList?.map((json) => WineModule.FromJson(json)).toList();
                        return new Column(
                          children: <Widget>[
                            CatalogWidget(twoCatalogList![index]),
                          ],
                        );
                      }, childCount: sonList?.length ?? 0),
                      itemExtent: 80.0
                  )
                ],
              ),
            ),
          ),
          new Positioned(
            left: 120.0,
            top: 120.0,
            child:new ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                ),
              onPressed:(){
                Navigator.pop(context);
              },
              child: new Row(
                children: <Widget>[
                  new ImageIcon(AssetImage("assets/home/back.png")),
                  new Text(
                      "返回 ",
                    style: TextStyle(color:Color.fromARGB(255, 148, 126, 101) ,fontSize: 14.0,fontFamily: "simsun"),
                  ),
                ],
              ),
            ),//退出按钮
          ),
          new Positioned(
              right: 120.0,
              top: 120.0,
              child:new ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                ),
               onPressed:(){
                  Navigator.of(context).pushNamed(HomePage.tag);
                  },
               child: new Row(
                 children: <Widget>[
                   new Text("首页 ",style: TextStyle(color:Color.fromARGB(255, 148, 126, 101) ,fontSize: 14.0,fontFamily: "simsun"),),
                   new ImageIcon(AssetImage("assets/home/home.png")),
                 ],
               ),
                ),//退出按钮

              )
        ],
      )
    );
  }
}

class CatalogWidget extends StatelessWidget {
  final WineModule wineModule;

  CatalogWidget(this.wineModule);

  @override
  Widget build(BuildContext context) {
    return new Container(
        width: 450.0,
        decoration: BoxDecoration(
          border:Border(bottom:BorderSide(width:2,color:Color.fromARGB(255, 148, 126, 101))),
        ),
        child: new Align(
          alignment: Alignment.center,
          child:new ListTile(
            leading: new Icon(
              Icons.fiber_manual_record,
              size: 20,
              color: Color.fromARGB(255, 148, 126, 101),
            ),
          title: new Text(
            wineModule.name ?? '',
            textAlign: TextAlign.left,
            style: new TextStyle(
              color: Color.fromARGB(255, 148, 126, 101),
              fontSize: 30.0,
              fontFamily: "simsun",
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing:new Text(wineModule.nameEn ?? '',
            textAlign: TextAlign.right,
            style: new TextStyle(
              color: Color.fromARGB(255, 148, 126, 101),
              fontSize: 30.0,
              fontFamily: "simsun",
              fontWeight: FontWeight.w600,
            ),
          ),
          onTap: () {
           if(wineModule.son_list == null || wineModule.son_list!.length <= 0){
              Navigator.push(context,new MaterialPageRoute(
                  builder:(BuildContext context){
                    return sonPicList(wineModule.pic,);
                  })
              );

            }else{
              Navigator.push(context,new MaterialPageRoute(
                  builder:(BuildContext context){
                    return SecondMenu(wineModule.son_list);
                  })
              );
            }
          },
        )
        ),
    );
  }
}




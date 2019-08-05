import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'second_menu_page.dart';
import 'son_page.dart';
import 'login_page.dart';


void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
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
   List<dynamic> pic;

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
      id: json['id'] as String,
      name: json['name'] as String,
      pid: json['pid'] as String,
      path: json['path'] as List<dynamic>,
      son_list: json['son_list'] as List<dynamic>,
      shopId:json['shop_id'] as String,
      nameEn:json['name_en'] as String,
      sort:json['sort'] as String,
      status:json['status'] as String,
      pic:json['pic'] as List<dynamic>,
    );
  }
}

class HomePage extends StatefulWidget {
  static String tag = 'home-page';
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var _result = '';

  //以及菜单的长度
  List oneCatalogList;
  int oneLength = 0;
  String shoplogo;

  //请求酒单列表
  Future getWineList() async {
//    从缓存中获取shopid
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String shopid = preferences.get('shopid');
    try {
      print('加载中');
      Response response;
      Dio dio = new Dio();
      FormData formData = new FormData.from({
        "shopid": "4",
        "format": "1",
//        "shopid": "13",
//          "shopid":shopid,
      });
      response = await dio.post(
//        "https://app.930pm.cn/home.php/ThApi/menu",
        "https://dev.partyke.cn/home.php/ThApi/menu",
        data: formData,
      );
      if (response.statusCode == 200) {
        if(response.data != "" || response.data!=null){
          print("解析数据成功");
          _decodeWineListJson(response.data);
        }else{
          print("解析数据失败");
        }


      } else {
        _result = 'error code : ${response.statusCode}';
      }
      setState(() {});
    } catch (exception) {
      print('exc:$exception');
      _result = '网络异常';
    }
  }
//解析json
  _decodeWineListJson(var body) {
    Map wineMap = new Map<String, dynamic>.from(body);
    oneCatalogList = wineMap['data'].map((json) => WineModule.FromJson(json)).toList();
    oneLength = oneCatalogList.length;
    }
//    删除缓存中的登录状态
  _removeLoginStatus() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove('loginStatus');
  }

  void showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => new Container(

        child:new AlertDialog(
          backgroundColor:Color.fromARGB(200, 255, 255, 255) ,
          contentPadding: EdgeInsets.fromLTRB(20.0,30.0,20.0,30.0),
//            decoration:BoxDecoration(
//              color:
//              border: Border.all(color: Color.fromARGB(180, 255, 255, 255), width: 1.0),
//              borderRadius: BorderRadius.circular(10.0),
//            ),
          title: new Container(

          child: new Column(
            children: <Widget>[
              new Container(
                margin: EdgeInsets.fromLTRB(20.0,30.0,20.0,30.0),
              child:new Image.asset("assets/home/tishi.png"),
              ),
              new Text(
                '确定退出当前账号？',
                style: new TextStyle(
                  fontSize: 16.0,
                ),
              ),
              new Container(
                width:180.0,
                height: 46.0,
                margin: EdgeInsets.fromLTRB(20.0,20.0,20.0,20.0),
                child: new FlatButton(
                  child:new Text(
                    "确定",
                    style: new TextStyle(
                      fontSize: 16.0,
                      color: Colors.white,
                    ),
                  ),
                  shape: StadiumBorder(),
                  color: Colors.red,
                  onPressed: (){
                    _removeLoginStatus();
                    Navigator.of(context).pushNamed(LoginPage.tag);

                  },),
              ),
              new Container(
                  width: 180.0,
                  height: 46.0,
//                margin: EdgeInsets.fromLTRB(0.0,30.0,20.0,30.0),
                child: new FlatButton(
                  child:new Text(
                    "取消",
                    style: new TextStyle(
                      fontSize: 16.0,
                      color: Colors.white,
                    ),
                  ),
                  shape: StadiumBorder(),
                  color: Color.fromARGB(255, 58, 58, 58),
                  onPressed: (){
                    Navigator.of(context).pop();

                  },)
              ),
            ],
          ),
        ),
        )
      ),
    );
  }

  @override
  void initState() {
    getWineList();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: new Stack(
        children: <Widget>[
          new Container(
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
                    return new Column(
                      children: <Widget>[
                        OneCatalogWidget(oneCatalogList[index]),
                      ],
                    );
                  }, childCount: oneLength),
                  itemExtent: 80.0
                )
              ],
            ),
          ),
          new Positioned(
            right: 0.0,
            top: 155.0,
            child:new FlatButton(//退出按钮
              padding: EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
              child:new Image.asset("assets/home/out.png"),
              onPressed:(){
                showAlertDialog(context);
//                _removeLoginStatus();
//                Navigator.of(context).pushNamed(LoginPage.tag);
              },
    )

          )
        ]
      ),
    );
  }
}

class OneCatalogWidget extends StatelessWidget {
  WineModule wineModule;

  OneCatalogWidget(this.wineModule);

  @override
  Widget build(BuildContext context) {
    return  new Container(
      width: 450.0,
      decoration: BoxDecoration(
          border:Border(bottom:BorderSide(width:2,color:Color.fromARGB(255, 148, 126, 101))),
      ),
      child:  new Align(
        alignment: Alignment.center,
        child:new ListTile(
          leading: new Icon(
            Icons.fiber_manual_record,
            size: 20,
            color: Color.fromARGB(255, 148, 126, 101),
          ),
          title: new Text(
          wineModule.name,
            textAlign: TextAlign.left,
            style: new TextStyle(
              color: Color.fromARGB(255, 148, 126, 101),
              fontSize: 30.0,
              fontFamily: "simsun",
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing:new Text(wineModule.nameEn,
            textAlign: TextAlign.right,
            style: new TextStyle(
              color: Color.fromARGB(255, 148, 126, 101),
              fontSize: 30.0,
              fontFamily: "simsun",
              fontWeight: FontWeight.w600,
            ),
          ),
          onTap: () {
            if(wineModule.son_list == "" || wineModule.son_list == null || wineModule.son_list.length <= 0){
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
        ),
      ),
    );
  }
}



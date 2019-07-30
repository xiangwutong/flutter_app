import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter get datas",
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class WineModule  {
  final String id;
  final String name;
  final String pid;
  final String path;
  final String token;
  final String shopId;
  final String nameEn;
  final String first;
  final String sort;
  final String status;
//  final List<dynamic> pic;
  final String description;
  final String create_time;
  final String update_time;

  WineModule({
    this.id,
    this.name,
    this.pid,
    this.path,
    this.token,
    this.shopId,
    this.nameEn,
    this.first,
    this.sort,
    this.status,
//    this.pic,
    this.description,
    this.create_time,
    this.update_time,
  });

  factory WineModule.FromJson(Map<String, dynamic> json) {
    return WineModule(
      id: json['id'] as String,
      name: json['name'] as String,
      pid: json['pid'] as String,
      path: json['path'] as String,
      token: json['token'] as String,
      shopId:json['shop_id'] as String,
      nameEn:json['name_en'] as String,
      first:json['first'] as String,
      sort:json['sort'] as String,
      status:json['status'] as String,
//      pic:json['pic'] as List<dynamic>,
      //new Map<String, dynamic>.from(body)
      description:json['description'] as String,
      create_time:json['create_time'] as String,
      update_time:json['update_time'] as String,
    );
  }
}

class HomePage extends StatefulWidget {
  static String tag = 'home-page';
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  String _user, _password;
  bool _isObscure = true;
  bool _isShow = true;
  String tipText = "";
  var _result = '';
  var _decodeResult = '';
  List _oneCatalog;

  //这个map是用来存储目录层级关系的，key为父id，value是这个父id下的所有子节点的id
  Map<String, List<String>> catalogMap = new Map<String, List<String>>();

  //这个map是用来存储每一个data属性的，key为WineModule中的id，value是WineModule对象
  Map<String, WineModule> detailMap = new Map<String, WineModule>();

  //请求酒单列表
  Future getWineList() async {
//    从缓存中获取shopid
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String shopid = preferences.get('shopid');
    print('shopid:$shopid');
    try {
      print('加载中');
      Response response;
      Dio dio = new Dio();
      FormData formData = new FormData.from({
//        "shopid": "4",
        "shopid": "13",
//          "shopid":shopid,
      });
      response = await dio.post(
        "https://app.930pm.cn/home.php/ThApi/menu",
//        "https://dev.partyke.cn/home.php/ThApi/menu",
        data: formData,
      );
      if (response.statusCode == 200) {
        print(new Map<String, dynamic>.from(response.data));
        _decodeWineListJson(response.data);
        setState(() {
          Map cMaps = new Map<String, dynamic>.from(catalogMap);
          _oneCatalog = cMaps["0"];
          return _oneCatalog;
        });
      } else {
        _result = 'error code : ${response.statusCode}';
      }

    } catch (exception) {
      print('exc:$exception');
      _result = '网络异常';
    }
  }

  _decodeWineListJson(var body) {
    Map wineMap = new Map<String, dynamic>.from(body);
    List items = wineMap['data'].map((json) => WineModule.FromJson(json)).toList();
//item是每一个WineModule，
    for (var item in items) {
      if (catalogMap.containsKey(item.pid)) {
        catalogMap[item.pid].add(item.id);
      } else {
        List<String> l = new List();
        l.add(item.id);
        catalogMap[item.pid] = l;
      }
      detailMap[item.id] = item;
    }
    
    print(catalogMap);
    print("-------------");
    print(new Map<String, dynamic>.from(detailMap));

  }





  @override
  void initState() {
    super.initState();
    getWineList();
  }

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
          child:new ListView.builder(
            itemCount:_oneCatalog.length,
            itemBuilder: (BuildContext context, int index) {
            print("---------------+++++++++++++++++");
            print(_oneCatalog);
            print(_oneCatalog.length);
            print(detailMap[_oneCatalog[index]].name);
            print("----------------------------");
            return new Text("text $index");
//            return detailMap(_oneCatalog[index]);
          },
        ),
      ),
      ),
    );
  }
}


class OneCatalogWidget extends StatelessWidget {
  final WineModule wineModule;

  OneCatalogWidget(this.wineModule);

  @override
  Widget build(BuildContext context) {
    return new ListTile(
      leading: new Icon(
        Icons.camera,
        size: 50,
        color: Colors.cyan,
      ),
      title: new Text(wineModule.name),
    );
  }
}


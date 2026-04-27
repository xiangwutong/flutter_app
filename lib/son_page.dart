import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  List<dynamic>? picList;
  runApp(
      new MaterialApp(home: new sonPicList(picList)));
}

class WineModule  {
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
      shopId:json['shop_id'] as String?,
      nameEn:json['name_en'] as String?,
      sort:json['sort'] as String?,
      status:json['status'] as String?,
      pic:json['pic'] as List<dynamic>?,
      //new Map<String, dynamic>.from(body)
    );
  }
}

class DotsIndicator extends AnimatedWidget {
  DotsIndicator({
    required this.controller,
    required this.itemCount,
    required this.onPageSelected,
    this.color = Colors.white,
  }) : super(listenable: controller);

  /// The PageController that this DotsIndicator is representing.
  final PageController controller;

  /// The number of items managed by the PageController
  final int itemCount;

  /// Called when a dot is tapped
  final ValueChanged<int> onPageSelected;

  /// The color of the dots.
  ///
  /// Defaults to `Colors.white`.
  final Color color;

  // The base size of the dots
  static const double _kDotSize = 8.0;

  // The increase in the size of the selected dot
  static const double _kMaxZoom = 2.0;

  // The distance between the center of each dot
  static const double _kDotSpacing = 25.0;

  Widget _buildDot(int index) {
    double selectedness = Curves.easeOut.transform(
      max(
        0.0,
        1.0 - ((controller.page ?? controller.initialPage) - index).abs(),
      ),
    );
    double zoom = 1.0 + (_kMaxZoom - 1.0) * selectedness;
    return new Container(
      width: _kDotSpacing,
      child: new Center(
        child: new Material(
          color: color,
          type: MaterialType.circle,
          child: new Container(
            width: _kDotSize * zoom,
            height: _kDotSize * zoom,
            child: new InkWell(
              onTap: () => onPageSelected(index),
            ),
          ),
        ),
      ),
    );
  }

  Widget build(BuildContext context) {
    return new Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: new List<Widget>.generate(itemCount, _buildDot),
    );
  }
}

class sonPicList extends StatefulWidget {
  final List<dynamic>? picList;
  sonPicList(this.picList,);
  static String tag = 'son_page';
  @override
  _sonPicListPage createState() => _sonPicListPage(this.picList);
}
class _sonPicListPage extends State<sonPicList> {
  String? wineName;
  String? wineId;
  List<dynamic>? picList;
  static const _kDuration = const Duration(milliseconds: 300);
  static const _kCurve = Curves.ease;
  _sonPicListPage(this.picList);
  final _controller = new PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:new Stack(
          children: <Widget>[
          new PageView.builder(
              physics: new AlwaysScrollableScrollPhysics(),
              controller: _controller,
              itemCount: picList?.length ?? 0,
              itemBuilder: (BuildContext context, int index) {
                return new Image.network(picList![index]);
              },
      ),
      new Positioned(
        bottom: 0.0,
        left: 0.0,
        right: 0.0,
        child: new Container(
          color: Colors.grey[800]?.withOpacity(0.5),
//          padding: const EdgeInsets.all(20.0),
          child: new Center(
            child: new DotsIndicator(
              controller: _controller,
              itemCount: picList?.length ?? 0,
              onPageSelected: (int page) {
                _controller.animateToPage(
                  page,
                  duration: _kDuration,
                  curve: _kCurve,
                );
              },
            ),
          ),
        ),
      ),
      new Positioned(
        right: 0.0,
        top: 0.0,
        child:Container(
            width: 50.0,
            height: 50.0,
            child:new TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
              ),
              onPressed:(){
                Navigator.pop(context);
              },
              child:new Image.asset("assets/home/close.png"),
            ),//关闭按钮
          ),
        ),
      ],
    ),
    );
  }
}
class OneCatalogWidget extends StatelessWidget {
  final WineModule wineModule;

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
        title: new Text(wineModule.name ?? '', style: new TextStyle(
          color: Color.fromARGB(255, 148, 126, 101),
          fontSize: 30.0,
          fontWeight: FontWeight.w600,
        ),
        ),
      ),
    );
  }
}




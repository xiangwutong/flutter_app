import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:crypto/crypto.dart';
import 'home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  static String tag = 'login-page';
  @override
  _LoginPageState createState() => new _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String? _user, _password;
  bool _isObscure = true;
  bool _isShow = true;
  String tipText = "";
  var _result = '';
  var _decodeResult = '';

  //请求登陆接口
  loadDataByDio() async {
    var password = Uri.encodeComponent(_password!);
    var resultStr = md5.convert(utf8.encode("password=$password&username=$_user")).toString();
    var _sign = md5.convert(utf8.encode(resultStr)+utf8.encode("cccccc")).toString();

    try {
      print('登录中...');
      print("password=$password&username=$_user");
      Response response;
      Dio dio = new Dio();
      FormData formData = new FormData.fromMap({
        "password":_password,
        "username":_user,
        "sign":_sign,
        "app_key":"jiudianban"

      });
      response = await dio.post(
        // "https://dev.partyke.cn/api.php/Login/shopLogin",
       "https://app.930pm.cn/api.php/Login/shopLogin",
        data:  formData,
      );
//      13901234567
//      zhyd_123456789
      if (response.statusCode == 200) {
        print(password);
        print("----------");
        print(response.data);
        _decodeTest(response.data);
            print(new Map<String, dynamic>.from(response.data)) ;
      } else {
        _result = 'error code : ${response.statusCode}';
      }
    } catch (exception) {
      print('exc:$exception');
      _result = '网络异常';
    }
    setState(() {});
  }

//  检测数据
  _decodeTest(var body){
    Map userMap = new Map<String, dynamic>.from(body);
    String status = userMap['status'];
    String shop_id = userMap['data']['shop_id'];
    String shop_logo = userMap['data']['shop_logo'];
    if(status == "0"){
      Navigator.of(context).pushNamed(HomePage.tag);
      _onClick(shop_id,shop_logo);
    }else{
      _isShow = false;
      tipText = "您输入的账号或者密码不正确，请重新输入";
    }
  }

//  存储shopid
  Future _onClick(v,logo) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString('shopid', v);
    preferences.setString('loginStatus', "true");
    preferences.setString('shoplogo', logo);
  }

  //  logo
  Container buildLogo(BuildContext){
    return Container(
      width: 100.0,
      height: 100.0,
      child: new Image.asset("assets/login/logo.png")
    );
  }

  //  app名
  Container buildLogoTxt(BuildContext){
    return Container(
        margin: new EdgeInsets.fromLTRB(0.0, 25.0, 0.0, 100.0),
        child:new Center(
          child: new Text('九点半电子菜单',style: new TextStyle(color: Colors.white,fontSize: 28.0 ,fontWeight:FontWeight.w600),),
        )
    );
  }

  //  用户类型
  Container buildFormTxt(BuildContext){
    return Container(
      margin: new EdgeInsets.fromLTRB(0.0, 0.0, 0.0,40.0),
      child: new Center(
        child: new Text('商家登录',style: new TextStyle(color: Colors.black,fontSize: 30.0 ,fontWeight:FontWeight.w600 ),),
      ),
    );
  }

  //用户名
  Theme buildAccount(BuildContext context){
    return Theme(
      data: new ThemeData(primaryColor: Colors.transparent, ),
      child: new Container(
        width: 365.0,
        child: new TextFormField(
          validator: (String? value) {
            if (value == null || value.isEmpty) {
              return '请输入账号';
            }
            return null;
          },
          autofocus: false,
          decoration: new InputDecoration(
            fillColor: Colors.white,
            filled: true,
            hintText: '请输入账号/手机号',
            contentPadding: new EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
            border: new OutlineInputBorder(
              borderRadius: BorderRadius.circular(32.0),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Image.asset(
              "assets/login/account.png",
              fit: BoxFit.none,
            ),
          ),
          onSaved: (String? value) => _user = value,
        ),
      )
    );
  }

  //密码
  Theme buildPassword(BuildContext context){
    return Theme(
      data: new ThemeData(primaryColor: Colors.transparent, ),
      child:Container(
        width: 356.0,
        margin: new EdgeInsets.fromLTRB(0.0, 30.0, 0.0,0.0),
        child: TextFormField(
          onSaved: (String? value) => _password = value,
          obscureText: _isObscure,
          validator: (String? value) {
            if (value == null || value.isEmpty) {
              return '请输入密码';
            }
            return null;
          },
          autofocus: false,
          decoration:  new InputDecoration(
              fillColor: Colors.white,
              filled: true,
              prefixIcon: Image.asset(
                "assets/login/pswd.png",
                fit: BoxFit.none,
              ),
              hintText: '请输入密码',
              contentPadding: new EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
              border: new OutlineInputBorder(
                borderRadius: BorderRadius.circular(32.0),
                borderSide: BorderSide.none,
              )
          ),
        ),
      ),
    );
  }

//  错误信息
  Offstage buildErrorMsg(BuildContext context){
    return Offstage(
      offstage: _isShow,
      child: new Container(
            padding: new EdgeInsets.only(left: 96.0,top: 20.0,bottom: 0.0),
            child:new Row(
              children: <Widget>[
                new Image.asset(
                    'assets/login/tips.png'
                ),
                new Text(tipText)
              ],
            )
        )
    );
  }
//  登录按钮
  Container buildeLoginButton(BuildContext context){
    return Container(
      margin: new EdgeInsets.only(top: 32.0),
      width: 356.0,
      height: 46.0,
      child: new TextButton(
        onPressed: (){
//          Navigator.of(context).pushNamed(HomePage.tag);
          if (_formKey.currentState?.validate() ?? false) {
            //只有输入的内容符合要求通过才会到达此处
            _formKey.currentState?.save();
            loadDataByDio();
          }
        },
        style: TextButton.styleFrom(
          shape: StadiumBorder(),
          backgroundColor: Colors.black,
        ),
        child: new Text('登录',style: new TextStyle(color: Colors.white,fontSize: 22.0),),
      ),
    );
  }

  //form
  Container buildFrom(BuildContext context){
    return new Container(
//        width: 300.0,
     child:new Form(
          key: _formKey,
          child: Container(
            padding: new EdgeInsets.fromLTRB(40.0, 45.0, 40.0, 45.0),
            decoration:BoxDecoration(
              color:Color.fromARGB(180, 255, 255, 255),
              border: Border.all(color: Color.fromARGB(180, 255, 255, 255), width: 1.0),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child:new Column(
              children: <Widget>[
                buildFormTxt(context),
                buildAccount(context),
                buildPassword(context),
                buildErrorMsg(context),
                buildeLoginButton(context),
              ],
            ),
          ),
        )
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: new Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/login/bg.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child:new Center(
            child: new Container(
              width: 400,
              child: new ListView(
                shrinkWrap: true,
//                padding: new EdgeInsets.only(left: 180.0,right: 180.0),
                children: <Widget>[
                  buildLogo(context),
                  buildLogoTxt(context),
                  buildFrom(context),
                ],
              ),
            ),
          ),
          ),
    );
  }
}


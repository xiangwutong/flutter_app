import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class LoginPage extends StatefulWidget {
  static String tag = 'login-page';
  @override
  _LoginPageState createState() => new _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String _user, _password;
  bool _isObscure = true;
  Color _eyeColor;
  var _result = '';
  var _decodeResult = '';

  loadDataByDio() async {
    var resultStr = md5.convert(utf8.encode("password=$_password&username=$_user")).toString();
    var _sign = md5.convert(utf8.encode(resultStr)+utf8.encode("cccccc")).toString();

    try {
      print('登陆中');
      Response response;
      Dio dio = new Dio();
      FormData formData = new FormData.from({
        "password":_password,
        "username":_user,
        "sign":_sign,
        "app_key":"jiudianban"

      });
      response = await dio.post(
          "https://dev.partyke.cn/api.php/Login/shopLogin",
        data:  formData,
      );
//      13901234567
//      zhyd_123456789
      if (response.statusCode == 200) {

      print( new Map<String, dynamic>.from(response.data)) ;
      print('========'+response.data.toString());
      Map userMap = new Map<String, dynamic>.from(response.data);
      String status = userMap['status'];
      print(status);

//      var user = new User.fromJson(userMap);
//        _decodeTest(response.data);
      } else {
        _result = 'error code : ${response.statusCode}';
      }
    } catch (exception) {
      print('exc:$exception');
      _result = '网络异常';
    }
    setState(() {});
  }
  _decodeTest(var body) {
    bool usertxt = body['success'];
    String errMess = body['message'];
    if (usertxt == false) {
      _modalBottomSheetMenu(errMess);
    } else {
//      Navigator.of(context).pushNamed(HomePage.tag);
    }
  }

//    else {
//      Navigator.of(context).pushAndRemoveUntil(
//          new MaterialPageRoute(builder: (context) => new NavBar()),
//              (route) => route == null);
//    }
//  }
  _modalBottomSheetMenu(errMess) {
    showModalBottomSheet(
        context: context,
        builder: (builder) {
          return new Container(
            height: 50.0,
            child: new Container(
                decoration: new BoxDecoration(
                  color: Colors.grey,
                ),
                child: new Center(
                  child: new Text(errMess,style: TextStyle(color: Colors.white),),
                )),
          );
        });
  }

  //  logo
  Container buildLogo(BuildContext){
    return Container(
      margin: new EdgeInsets.fromLTRB(0.0, 122.0, 0.0, 0.0),
      width: 50.0,
      height: 50.0,
      child: new CircleAvatar(
        backgroundColor: Colors.transparent,
        child: new Image.asset(
            'assets/login/logo.png'
        ),
      ),
    );
  }

  //  app名
  Container buildLogoTxt(BuildContext){
    return Container(
        margin: new EdgeInsets.fromLTRB(0.0, 25.0, 0.0, 76.0),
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
      child: new TextFormField(
        validator: (String value) {
          if (value.isEmpty) {
            return '请输入账号';
          }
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
        onSaved: (String value) => _user = value,
      ),
    );
  }

  //密码
  Theme buildPassword(BuildContext context){
    return Theme(
      data: new ThemeData(primaryColor: Colors.transparent, ),
      child:Container(
        margin: new EdgeInsets.fromLTRB(0.0, 30.0, 0.0,0.0),
        child: TextFormField(
          onSaved: (String value) => _password = value,
          obscureText: _isObscure,
          validator: (String value) {
            if (value.isEmpty) {
              return '请输入密码';
            }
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
  Container buildeErrorMsg(BuildContext context){
    return Container(
        padding: new EdgeInsets.only(left: 26.0,top: 20.0,bottom: 32.0),
        child:new Row(
          children: <Widget>[
            new Image.asset(
                'assets/login/tips.png'
            ),
            new Text("您输入的账号或者密码不正确，请重新输入")
          ],
        )
    );
  }
//  登录按钮
  Container buildeLoginButton(BuildContext context){
    return Container(
      width: 356.0,
      height: 46.0,
      child: new FlatButton(
        onPressed: (){
//          Navigator.of(context).pushNamed(HomePage.tag);
          if (_formKey.currentState.validate()) {
            //只有输入的内容符合要求通过才会到达此处
            _formKey.currentState.save();
            loadDataByDio();
          }
        },
        shape: StadiumBorder(),
        color: Colors.black,
        child: new Text('登录',style: new TextStyle(color: Colors.white,fontSize: 22.0),),
      ),
    );
  }
  //form
  Form buildFrom(BuildContext context){
    return Form(
      key: _formKey,
      child: Container(
        padding: new EdgeInsets.fromLTRB(40.0, 45.0, 40.0, 45.0),
        decoration:BoxDecoration(
          color:Color.fromARGB(180, 255, 255, 255),
          border: Border.all(color: Color.fromARGB(180, 255, 255, 255), width: 1.0),
          borderRadius: BorderRadius.circular(10.0),
        ),
        width: 446.0,
        child:new Column(
          children: <Widget>[
            buildFormTxt(context),
            buildAccount(context),
            buildPassword(context),
            buildeErrorMsg(context),
            buildeLoginButton(context),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: new Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/login/bg.jpg"),
                fit: BoxFit.cover,
              ),
            ),
            child: new Center(
              child: new ListView(
                shrinkWrap: true,
                padding: new EdgeInsets.only(left: 24.0,right: 24.0),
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


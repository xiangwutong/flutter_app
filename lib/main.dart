//import 'package:flutter/material.dart';
//
//void main() => runApp(AbizApp ());
//
//class AbizApp extends StatelessWidget {
//  @override
//  Widget build(BuildContext context) {
//    return MaterialApp(
//      title: 'Title',
//      theme: ThemeData(
//        primarySwatch: Colors.blue,
//      ),
//      home:
//      //AppFuncBrowse(),
//      LoginPage(),
//    );
//  }
//}
//class LoginPage extends StatefulWidget {
//  @override
//  _LoginPageState createState() {
//    // TODO: implement createState
//    return _LoginPageState();
//  }
//}
//class _LoginPageState extends State<LoginPage> {
//  Widget build(BuildContext context) {
//    return Scaffold(
//      body: Container(
//        decoration: BoxDecoration(
//          image: DecorationImage(
//            image: AssetImage("assets/login/bg.jpg"),
//            fit: BoxFit.cover,
//          ),
//        ),
//        child:
//        Column(
//          crossAxisAlignment: CrossAxisAlignment.start,
//          children: <Widget>[
//            _buildTopBannerWidget(),
//            _buildAccountLoginTip(),
//            _buildEditWidget(),
//          ],
//        ),
//      ),
//    );
//  }
//}
////菜单logo
//_buildTopBannerWidget() {
//  return Container(
//    margin: const EdgeInsets.fromLTRB(0.0, 120.0, 0.0, 0.0),
//    child:Center(
//      child: Image.asset(
//        "assets/login/logo.png",
//        fit: BoxFit.contain,
//        width: 52.0,
//        height: 52.0,
//      ),
//    )
//  );
//}
//
////菜单描述
// _buildAccountLoginTip() {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(0.0, 25.0, 0.0, 0.0),
//       child:Center(
//         child: Text(
//           "九点半电子菜单",
//           maxLines: 1,
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             fontSize: 20,
//             color: Colors.white,
//            fontWeight: FontWeight.w600
//           ),
//         ),
//       ),
//     );
//   }
//
////登录表单背景
// _buildEditWidget() {
//     return Center(
//       child:Container(
//         width:400.0,
//         height:320.0,
//         margin:const EdgeInsets.fromLTRB(0.0,40.0,0.0,0.0),
//         decoration: new BoxDecoration(
//           color: Color.fromARGB(180,255,255,255),
//           border: new Border.all(width: 1, color: Color.fromARGB(180,255,255,255)),
//           borderRadius: BorderRadius.all(Radius.circular(20.0)),
//         ),
//         child:  Padding(
//           padding: EdgeInsets.all(10.0),
//           //用户名输入框
//             var usernameController = new TextEditingController();
//           child: TextField(
//             //控制器
//             controller: usernameController,
//             maxLength: 11,
//             maxLines: 1,
//             //是否自动更正
//             autocorrect: true,
//             //是否自动对焦
//             //              autofocus: true,
//             decoration: new InputDecoration(
//               //                hintText: "请输入用户名",
//               labelText: "请输入用户名",
//               helperText: "用户名",
//               icon: new Icon(Icons.account_box),
//             ),
//             onChanged: (text) {
//               //内容改变的回调
//               print('change $text');
//             },
//             onSubmitted: (text) {
//               //内容提交(按回车)的回调
//               print('submit $text');
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//
//
//
import 'package:flutter/material.dart';

import 'home_page.dart';
import 'login_page.dart';

void main() => runApp(new MyApp());

class MyApp extends StatelessWidget {
  final routes = <String,WidgetBuilder>{
    LoginPage.tag:(context)=>LoginPage(),
    HomePage.tag:(context)=>HomePage(),
  };
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return new MaterialApp(
      title: 'Login Page',
      debugShowCheckedModeBanner: false,
      theme: new ThemeData(
        primarySwatch: Colors.lightBlue,
        fontFamily: 'Nunito',
      ),
      home: new LoginPage(),
      routes: routes,
    );
  }
}

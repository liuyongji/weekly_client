
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:window_manager/window_manager.dart';

import 'app/app_data.dart';
import 'app/global.dart';
import 'app/logger.dart';
import 'app/network/http_service.dart';
import 'app/route_observers.dart';
import 'app/routes.dart';
import 'helper/ui_helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runInitApp();
}
void runInitApp() async {
  Logger.init(tag: 'AIWhale',isDebug: isDebug);
  ///初始化本地数据
  await AppData.initData();

  await HttpService.doInit();

  if(UniversalPlatform.isWindows) {
    windowManager.ensureInitialized().then((response){
      const double windowWidth = 1500;
      const double windowHeight = 1000;
      windowManager.setSize(Size(windowWidth, windowHeight));
    }).then((response){

    });
  }

  runApp(MyApp());
}

// ignore: must_be_immutable
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    UIHelper.initialize(context);
    // DatabaseHelper dbHelper = DatabaseHelper();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,//强制竖屏
      DeviceOrientation.portraitDown
    ]);


    return ScreenUtilInit(
      //填入设计稿中设备的屏幕尺寸,单位dp
        designSize: Size(720, 1280),
        minTextAdapt: true,
        builder: (context,child) => GetMaterialApp(
          theme: ThemeData.dark(),
          // translations: Intl(),
          enableLog: true,
          initialRoute: Routes.main,
          getPages: Routes.getPages,
          navigatorObservers: [RouteObservers()],
          // locale: Intl().locales[0],
          // fallbackLocale: Intl().locales[0], ///添加一个默认语言选项，以备上面指定的语言翻译 不存在
          // supportedLocales: Intl().locales,
          // localizationsDelegates: [
          //   // S.delegate,
          //   GlobalMaterialLocalizations.delegate, /// 指定本地化的字符串和一些其他的值
          //   GlobalCupertinoLocalizations.delegate, /// 对应的Cupertino风格
          //   GlobalWidgetsLocalizations.delegate, /// 指定默认的文本排列方向, 由左到右或由右到左
          // ],
          builder: (context,widget){
            return MediaQuery(///设置文字大小不随系统设置改变
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
                child: widget ?? Container()
            );
          },
        )
    );
  }
}

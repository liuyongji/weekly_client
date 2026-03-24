
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../app/network/http_service.dart';
import '../../app/global.dart';
import '../../bean/event_task_bean.dart';
import 'main_state.dart';

class MainLogic extends GetxController {
  final state = MainState();
  StreamSubscription<EventTaskBean>? subscription;

  // final _rangersAppLogPlugin = RangersAppLog();

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
    subscription = behaviorBus.on<EventTaskBean>().listen((event) {
      if(event.key==EventTaskBean.paySuccess){

        login();
      }

    });
  }

  @override
  void onClose() {
    subscription?.cancel();
    super.onClose();
  }

  Future<void> init() async {

    // HttpService.init().then((value) {
    // });

  }

  Future<void> login({mobile='',code=''}) async {

    

  }

  Future<void> checkPermission(BuildContext context) async {
    ///android权限申请需要在AndroidManifest.xml里添加对应的权限声明
    ///iOS
    // You can request multiple permissions at once.
    
  }


  changeLanguage() {
    var locale = Get.locale;
    if(locale?.languageCode == 'cn'){
      Get.updateLocale(Locale('en','EN'));
    } else {
      Get.updateLocale(Locale('cn','ZH'));
    }

  }


}

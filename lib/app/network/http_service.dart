
import 'dart:convert';
import 'dart:core';


import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:universal_platform/universal_platform.dart';

import '../../bean/init.dart';
import '../logger.dart';
import 'base_response_entity.dart';
import 'error_response_handler.dart';
import 'retrofit_client.dart';

class HttpService{

  static late RetrofitClient _client;
  static int uid=0;
  static String token='';
  static String wxappid='';
  static String platform='';
  static String advId='';
  static int device=3;
  static String idfv='';
  static var _dio = Dio();

  static Map<String,dynamic> generalParams(Map<String,dynamic> params){
    var generalParams={
      'wxappid':wxappid,//'ttcd26bb9b522cdd7901'
      'platform':platform,
      'device':device,
      'uid':uid,//14008888,
      'token':token,//'fe9bf34220d78b0175cfaac',
      'adv_id':advId,
      'idfv':idfv,
    };
    params.addAll(generalParams);
    return params;
  }


  static Future<void> doInit() async {
    if(UniversalPlatform.isAndroid) {
      device = 2;
      // AndroidDeviceInfo androidInfo = await DeviceInfoPlugin().androidInfo;

    }
    if(UniversalPlatform.isIOS) {
      device = 1;
      IosDeviceInfo iosInfo = await DeviceInfoPlugin().iosInfo;
      idfv=iosInfo.identifierForVendor??'';

    }

    _dio = Dio();
    _dio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler){
          // options.headers["Content-Type"] = "application/x-www-form-urlencoded";
          // options.headers["Accept-Language"] = Intr().currentLocale().languageCode;

          //设备信息【PC:PC网页端,MP:移动端,APP:原生APP】
          //网站ID
          //机器型号
          //系统版本号【APP强制使用】
          // var commonParams = {"machineModel":Constants.model(),"siteId":"9000","siteType":"1","terminal":"APP","version":Constants.version()};
          // options.queryParameters.addAll(commonParams);
          loggerArray(["发起请求","${options.baseUrl}${options.path}\n","${options.method}\n","${options.headers}\n",options.data ?? options.queryParameters]);
          handler.next(options);
        },
        onResponse: (response, handler){
          loggerArray(["返回响应",response.requestOptions.path,response.statusCode,"${response.statusMessage}\n",jsonEncode(response.data)]);
          // print(response.data.toString());
          if(response.statusCode == 200){
            handler.next(response);
          }else {
            ErrorResponseHandler().onErrorHandle({"code": response.statusCode,"message": response.statusMessage});
          }
        },
        onError: (DioException e, handler){
          loggerArray(["异常响应",e.toString()]);
          handler.next(e);
        }
    ));
    _dio.interceptors.add(RetryInterceptor(
      dio: _dio,
      logPrint: print, // specify log function (optional)
      retries: 3, // retry count (optional)
      retryDelays: const [ // set delays between retries (optional)
        Duration(seconds: 1), // wait 1 sec before first retry
        Duration(seconds: 3), // wait 2 sec before second retry
        Duration(seconds: 5), // wait 3 sec before third retry
      ],
    ));
    _client = RetrofitClient(_dio);
  }



  ///游戏返回体
  ///封装请求体，自动处理各种异常问题
  static Future<T> buildFuture<T>(RequestCallback callback,{bool loading = true,bool needMsg = false,bool errorHandler = true}) async {
    // if(loading){ EasyLoading.show(maskType: EasyLoadingMaskType.black,status: Intr().jiazaizhong); }
    try{
      var value = await callback.call();
      // if(loading){ EasyLoading.dismiss(); }
      if(value.isOk()){
        ///data为null时处理
        return Future.value(value.data ?? (needMsg ? value.errorMsg.toString():""));
      } else {
        if(errorHandler){ ErrorResponseHandler().onErrorHandle({"code": value.errorCode,"message": value.errorMsg.toString()}); }
        return Future.error(value.errorCode??'');
      }
    }catch(error){
      loggerArray(["请求异常信息",error]);
      // if(loading){ EasyLoading.dismiss(); }
      if(errorHandler){ ErrorResponseHandler().onErrorHandle(error); }
      return Future.error(error);
    }
  }
  static Future<Init> init(){

    return buildFuture<Init>(()=> _client.init({}));
  }
  
 
  
  
  
}


typedef RequestCallback = Future<BaseResponseEntity<dynamic>> Function();

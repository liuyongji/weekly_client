


import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import '../../bean/init.dart';
import '../global.dart';
import 'base_response_entity.dart';



part 'retrofit_client.g.dart';

@RestApi(baseUrl: Global.base_url)
abstract class RetrofitClient{

  factory RetrofitClient(Dio dio, {String? baseUrl}) = _RetrofitClient;

  

  @GET('/api/ai/init')
  Future<BaseResponseEntity<Init>> init(@Queries() Map<String,dynamic> params);
 









}






















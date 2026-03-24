

import 'package:get/get.dart';

import '../ui/main/main_binding.dart';
import '../ui/main/main_page.dart';
import '../ui/allcollect/allcollect_binding.dart';
import '../ui/allcollect/allcollect_page.dart';
import '../ui/imagedetail/image_detail_page.dart';



class Routes {
  static final String main = "/";
  static final String allCollect = "/allCollect";
  static final String imageDetail = "/imageDetail";

  static final List<GetPage> getPages=[
    GetPage(name: main, binding: MainBinding(), page: () => MainPage()),
    GetPage(name: allCollect, binding: AllCollectBinding(), page: () => AllCollectPage()),
    GetPage(name: imageDetail, page: () => ImageDetailPage(image: Get.arguments)),
  ];
}






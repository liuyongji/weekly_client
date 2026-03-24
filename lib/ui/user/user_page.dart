import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'CustomUserItem.dart';
import '../../app/routes.dart';


class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
 
  @override
  void initState() {
    super.initState();
   
  }



  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('用户中心'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: buildPersonalInfo(),
    );
  }

    Widget buildPersonalInfo() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(16.0.w),
      padding: EdgeInsets.all(25.0.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 2,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 55.h),
          CustomUserItem('图片模式','', onTap: () => {}),
          CustomUserItem('全部收藏','', onTap: () {
            Get.toNamed(Routes.allCollect);
          }),
          
        ],
      ),
    );
  }

 
}

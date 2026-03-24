import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomUserItem extends StatelessWidget {
  String title;
  String subtitle;
  VoidCallback? onTap;

  CustomUserItem(this.title, this.subtitle, {this.onTap});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 28.sp,
                color: Colors.black,
              ),
            ),
            Expanded(child: Text(subtitle, textAlign: TextAlign.right, style: TextStyle(
              fontSize: 28.sp,
              color: Color(0xFF666666),
            ))),
            SizedBox(width: 10.w),
            Image(
              image: AssetImage("assets/icons/ic_play.png"),
              height: 44.w,
              width: 44.w,
            ),
          ],
        ),
      ),
      Padding(padding: EdgeInsets.only(top: 20.w)),
      Divider(
        height: 1,
        color: Colors.grey[200],
      ),
      Padding(padding: EdgeInsets.only(top: 20.w)),
    ]);
  }
}
